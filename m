From: "retif" <oleks.kuksenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opentelemetry-util-http: add opentelemetry-semantic-conventions to dependencies
Date: Wed, 20 May 2026 17:48:54 +0000
Message-ID: <522313.patch.4f5eba2c961c@nixpkgs.nixlore.dev>
In-Reply-To: <522313@nixpkgs.nixlore.dev>
References: <522313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522313/commits/4f5eba2c961c390174df8f27ca93ef286ba3d942
X-GitHub-Login: retif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module `opentelemetry.util.http` imports
`opentelemetry.semconv.trace.SpanAttributes` at module-load time, so
`pythonImportsCheck = [ "opentelemetry.util.http" ]` fails at install-check
time with:

  ModuleNotFoundError: No module named 'opentelemetry.semconv'

if `opentelemetry-semantic-conventions` isn't in the package's runtime
environment. This goes unnoticed on architectures with broad
cache.nixos.org coverage (the pre-built derivation is pulled directly,
`pythonImportsCheckPhase` never runs locally), but cold-builds on arm64
hit it deterministically.

Add the dep so the package builds from source on any architecture.

The relevant import in upstream is at:
https://github.com/open-telemetry/opentelemetry-python-contrib/blob/main/util/opentelemetry-util-http/src/opentelemetry/util/http/__init__.py
---
 .../python-modules/opentelemetry-util-http/default.nix       | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/opentelemetry-util-http/default.nix b/pkgs/development/python-modules/opentelemetry-util-http/default.nix
index 88e0bab7af32..f265ab16332b 100644
--- a/pkgs/development/python-modules/opentelemetry-util-http/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-util-http/default.nix
@@ -2,6 +2,7 @@
   buildPythonPackage,
   hatchling,
   opentelemetry-instrumentation,
+  opentelemetry-semantic-conventions,
   opentelemetry-test-utils,
   pytestCheckHook,
 }:
@@ -15,6 +16,10 @@ buildPythonPackage {
 
   build-system = [ hatchling ];
 
+  dependencies = [
+    opentelemetry-semantic-conventions
+  ];
+
   nativeCheckInputs = [
     opentelemetry-instrumentation
     opentelemetry-test-utils
