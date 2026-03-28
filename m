From: "Vitor Pavan" <vipavani@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloak-config-cli: refactor: move to pkgs/by-name
Date: Sat, 28 Mar 2026 20:17:37 +0000
Message-ID: <504480.patch.bcb5c2b5f80b@nixpkgs.nixlore.dev>
In-Reply-To: <504480@nixpkgs.nixlore.dev>
References: <504480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504480/commits/bcb5c2b5f80b0bd65bfe05aedaaf3c4d86a4f116
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously nested under pkgs.keycloak.plugins, making it invisible
on search.nixos.org and unusable as a standalone CLI tool.

keycloak-config-cli is a standalone CLI, not a Keycloak server plugin.
Moving it to pkgs/by-name makes it a proper top-level attribute so users
can install it directly with nix profile install or systemPackages.

Also adds: makeWrapper for a `keycloak-config-cli` binary, meta.mainProgram,
meta.platforms, and passthru.updateScript.
---
 .../ke/keycloak-config-cli/package.nix        | 49 +++++++++++++++++++
 pkgs/by-name/ke/keycloak/all-plugins.nix      |  1 -
 .../keycloak/keycloak-config-cli/default.nix  | 37 --------------
 3 files changed, 49 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/ke/keycloak-config-cli/package.nix
 delete mode 100644 pkgs/by-name/ke/keycloak/keycloak-config-cli/default.nix

diff --git a/pkgs/by-name/ke/keycloak-config-cli/package.nix b/pkgs/by-name/ke/keycloak-config-cli/package.nix
new file mode 100644
index 000000000000..df21c7e3715f
--- /dev/null
+++ b/pkgs/by-name/ke/keycloak-config-cli/package.nix
@@ -0,0 +1,49 @@
+{
+  maven,
+  lib,
+  fetchFromGitHub,
+  jre_headless,
+  makeWrapper,
+  nix-update-script,
+}:
+maven.buildMavenPackage rec {
+  pname = "keycloak-config-cli";
+  version = "6.4.0";
+
+  src = fetchFromGitHub {
+    owner = "adorsys";
+    repo = "keycloak-config-cli";
+    tag = "v${version}";
+    hash = "sha256-Vg56Dz9U0eAJw+7u90MSZWmMIZttWYGXAwsXZsEfTj8=";
+  };
+
+  mvnHash = "sha256-tdh8hRqGXI3zuwy55dC3La9dm2naqeCEZT4qcw37iDI=";
+
+  # Tests use MockServer which needs to bind to a local port
+  __darwinAllowLocalNetworking = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm444 target/keycloak-config-cli.jar $out/share/keycloak-config-cli/keycloak-config-cli.jar
+    makeWrapper ${jre_headless}/bin/java $out/bin/keycloak-config-cli \
+      --add-flags "-jar $out/share/keycloak-config-cli/keycloak-config-cli.jar"
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/adorsys/keycloak-config-cli";
+    description = "Import YAML/JSON-formatted configuration files into Keycloak";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      jefferyoo
+      anish
+      vitorpavani
+    ];
+    mainProgram = "keycloak-config-cli";
+    platforms = jre_headless.meta.platforms;
+  };
+}
diff --git a/pkgs/by-name/ke/keycloak/all-plugins.nix b/pkgs/by-name/ke/keycloak/all-plugins.nix
index 99f123433053..5e36541557b5 100644
--- a/pkgs/by-name/ke/keycloak/all-plugins.nix
+++ b/pkgs/by-name/ke/keycloak/all-plugins.nix
@@ -6,7 +6,6 @@
 }:
 {
   keycloak-2fa-sms-authenticator = callPackage ./keycloak-2fa-sms-authenticator { };
-  keycloak-config-cli = callPackage ./keycloak-config-cli { };
   keycloak-discord = callPackage ./keycloak-discord { };
   keycloak-enforce-mfa-authenticator = callPackage ./keycloak-enforce-mfa-authenticator { };
   keycloak-magic-link = callPackage ./keycloak-magic-link { };
diff --git a/pkgs/by-name/ke/keycloak/keycloak-config-cli/default.nix b/pkgs/by-name/ke/keycloak/keycloak-config-cli/default.nix
deleted file mode 100644
index 2f9d8e722cba..000000000000
--- a/pkgs/by-name/ke/keycloak/keycloak-config-cli/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  maven,
-  lib,
-  fetchFromGitHub,
-}:
-maven.buildMavenPackage rec {
-  pname = "keycloak-config-cli";
-  version = "6.4.0";
-
-  src = fetchFromGitHub {
-    owner = "adorsys";
-    repo = "keycloak-config-cli";
-    tag = "v${version}";
-    hash = "sha256-Vg56Dz9U0eAJw+7u90MSZWmMIZttWYGXAwsXZsEfTj8=";
-  };
-
-  mvnHash = "sha256-tdh8hRqGXI3zuwy55dC3La9dm2naqeCEZT4qcw37iDI=";
-
-  # Tests use MockServer which needs to bind to a local port
-  __darwinAllowLocalNetworking = true;
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm444 -t "$out" target/keycloak-config-cli.jar
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://github.com/adorsys/keycloak-config-cli/";
-    description = "Import YAML/JSON-formatted configuration files into Keycloak";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      jefferyoo
-      anish
-    ];
-  };
-}
