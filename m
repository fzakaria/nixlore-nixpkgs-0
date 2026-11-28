From: "ncaq" <ncaq@ncaq.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/opentelemetry-collector: correct docs on validating env references
Date: Sat, 28 Nov 2026 02:14:31 +0000
Message-ID: <594427.patch.4d3ac43ea643@nixpkgs.nixlore.dev>
In-Reply-To: <594427@nixpkgs.nixlore.dev>
References: <594427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594427/commits/4d3ac43ea6435ae09367df13611ab1bdbf7a5c42
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release note and the `validateConfigOverrides` description added in
https://github.com/NixOS/nixpkgs/pull/559055 say that configurations
referencing `${env:VAR}` fail to build once `validateConfigFile` is
enabled, in the same way as `${file:/path}`.

That is not the case. `otelcol validate` fails on `${file:/path}` because
the file does not exist in the build sandbox, but an unset environment
variable resolves to an empty string instead of an error. A `${env:VAR}`
reference therefore only fails validation where the component rejects an
empty value, such as the endpoint of an exporter.

Reword both texts accordingly, and add two test cases that pin this
behavior down: a header value read from the environment validates without
any override, and an endpoint read from the environment does not.

Assisted-by: Claude Code (Claude Fable 5.2)
---
 .../manual/release-notes/rl-2611.section.md   | 10 +++--
 .../monitoring/opentelemetry-collector.nix    |  3 +-
 .../opentelemetry-collector-validate.nix      | 41 +++++++++++++++++++
 3 files changed, 49 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 38d756c20f7d..3b5c9b900314 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -326,10 +326,12 @@
   `isStorePath configFile`, which is `false` whenever `settings` is used, so
   the validation never applied to that case.
 
-  Configurations that reference confmap providers such as `${file:/path}` or
-  `${env:VAR}` for secrets will now fail to build, because `otelcol validate`
-  resolves those references and the files are not available in the build
-  sandbox. Set
+  Configurations that reference the `${file:/path}` confmap provider for
+  secrets will now fail to build, because `otelcol validate` resolves those
+  references and the files are not available in the build sandbox. References
+  to `${env:VAR}` do not fail by themselves, because an unset environment
+  variable resolves to an empty string; they only fail to build where the
+  component rejects an empty value. Set
   `services.opentelemetry-collector.validateConfigOverrides` to override the
   affected properties for validation only, for example
   `[ "extensions::bearertokenauth::token=stub" ]`, or set
diff --git a/nixos/modules/services/monitoring/opentelemetry-collector.nix b/nixos/modules/services/monitoring/opentelemetry-collector.nix
index b5449c34008e..5c6bfa0f08af 100644
--- a/nixos/modules/services/monitoring/opentelemetry-collector.nix
+++ b/nixos/modules/services/monitoring/opentelemetry-collector.nix
@@ -74,7 +74,8 @@ in
         Property overrides passed to `otelcol validate` as `--set` arguments,
         used only for validation and not for the configuration that is
         deployed. Use this configuration option if you are relying on confmap
-        providers like `''${file:/path}` and `''${env:VAR}` in your setup.
+        providers that cannot be resolved at build time, like `''${file:/path}`,
+        or `''${env:VAR}` in a property that must not be empty.
 
         Note: `::` separates path elements, because component names may
         themselves contain `.` and `/`.
diff --git a/nixos/tests/opentelemetry-collector-validate.nix b/nixos/tests/opentelemetry-collector-validate.nix
index c06d5d76e694..ff42f8b2578d 100644
--- a/nixos/tests/opentelemetry-collector-validate.nix
+++ b/nixos/tests/opentelemetry-collector-validate.nix
@@ -48,6 +48,33 @@ let
     };
   };
 
+  envRef = "\${env:OTEL_TOKEN}";
+
+  # A configuration that reads a secret from the environment. Unlike a missing
+  # file, an unset environment variable resolves to an empty string, so this
+  # validates without any override.
+  envSettings = {
+    receivers.otlp.protocols.http = { };
+    exporters.otlphttp = {
+      endpoint = "http://localhost:4318";
+      headers.authorization = "Bearer ${envRef}";
+    };
+    service.pipelines.logs = {
+      receivers = [ "otlp" ];
+      exporters = [ "otlphttp" ];
+    };
+  };
+
+  # The same, but in a property that the component requires to be non-empty.
+  emptyEnvSettings = {
+    receivers.otlp.protocols.http = { };
+    exporters.otlphttp.endpoint = "\${env:OTEL_ENDPOINT}";
+    service.pipelines.logs = {
+      receivers = [ "otlp" ];
+      exporters = [ "otlphttp" ];
+    };
+  };
+
   # A pipeline that references an exporter nobody configured.
   invalidSettings = {
     receivers.otlp.protocols.http = { };
@@ -70,6 +97,8 @@ let
     validateConfigOverrides = [ "exporters::otlphttp::headers::authorization=stub" ];
   };
   withoutOverrides = evalService { settings = secretSettings; };
+  fromEnv = evalService { settings = envSettings; };
+  fromEmptyEnv = evalService { settings = emptyEnvSettings; };
   invalid = evalService { settings = invalidSettings; };
 in
 # A configuration built from `settings` is always a store path, so it is always
@@ -91,6 +120,10 @@ runCommand "opentelemetry-collector-validate-test"
     validated = confOf withOverrides;
     invalidFailure = testers.testBuildFailure (confOf invalid);
     unresolvableFailure = testers.testBuildFailure (confOf withoutOverrides);
+    # Building `envValidated` passes without an override, because the unset
+    # environment variable resolves to an empty string.
+    envValidated = confOf fromEnv;
+    emptyEnvFailure = testers.testBuildFailure (confOf fromEmptyEnv);
   }
   ''
     # The override applies to validation only: the deployed configuration keeps
@@ -106,5 +139,13 @@ runCommand "opentelemetry-collector-validate-test"
     # because the secret does not exist in the sandbox.
     grep -F /var/lib/secrets/otel-token $unresolvableFailure/testBuildFailure.log
 
+    # An environment variable reference is kept as is in the deployed
+    # configuration.
+    grep -F ${lib.escapeShellArg envRef} $envValidated
+
+    # An unset environment variable only fails validation where the component
+    # rejects the resulting empty value.
+    grep -F otlphttp $emptyEnvFailure/testBuildFailure.log
+
     touch $out
   ''
