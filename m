From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.litestar: 2.21.1 -> 2.24.0
Date: Tue, 01 Sep 2026 16:48:02 +0000
Message-ID: <558849.patch.e6dbf21d3e61@nixpkgs.nixlore.dev>
In-Reply-To: <558849@nixpkgs.nixlore.dev>
References: <558849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558849/commits/e6dbf21d3e61ec34591ff8b4d76aa79e22e7e6f6
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/litestar/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/litestar/default.nix b/pkgs/development/python-modules/litestar/default.nix
index e0d0c0f0224b..a21a64f6e4ad 100644
--- a/pkgs/development/python-modules/litestar/default.nix
+++ b/pkgs/development/python-modules/litestar/default.nix
@@ -29,6 +29,7 @@
   piccolo,
   prometheus-client,
   opentelemetry-instrumentation-asgi,
+  opentelemetry-sdk,
   pydantic-extra-types,
   pydantic,
   email-validator,
@@ -60,14 +61,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "litestar";
-  version = "2.21.1";
+  version = "2.24.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "litestar-org";
     repo = "litestar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dH51GecYwVTnOO+F1FJnFR2VO3IvLbpKWbxK7jssak8=";
+    hash = "sha256-Smv3uzNOBQvOIESa0LCgcodzf9RhEWux2VtgCCVO5Hk=";
   };
 
   build-system = [ hatchling ];
@@ -105,7 +106,10 @@ buildPythonPackage (finalAttrs: {
     ];
     mako = [ mako ];
     minijinja = [ minijinja ];
-    opentelemetry = [ opentelemetry-instrumentation-asgi ];
+    opentelemetry = [
+      opentelemetry-instrumentation-asgi
+      opentelemetry-sdk
+    ];
     piccolo = [ piccolo ];
     picologging = lib.optionals (pythonOlder "3.13") [ picologging ];
     prometheus = [ prometheus-client ];
