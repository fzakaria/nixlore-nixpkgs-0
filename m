From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.githubkit: relax uv-build
Date: Sat, 24 Oct 2026 09:53:54 +0000
Message-ID: <578235.patch.503cf1aefc80@nixpkgs.nixlore.dev>
In-Reply-To: <578235@nixpkgs.nixlore.dev>
References: <578235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578235/commits/503cf1aefc804fca7cf3598b221f2fffbfd0fa02
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/githubkit/default.nix       | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/githubkit/default.nix b/pkgs/development/python-modules/githubkit/default.nix
index 6b3b665a1b33..cec502150499 100644
--- a/pkgs/development/python-modules/githubkit/default.nix
+++ b/pkgs/development/python-modules/githubkit/default.nix
@@ -32,6 +32,11 @@ let
         "githubkit-schemas"
       ];
 
+      postPatch = ''
+        substituteInPlace pyproject.toml \
+          --replace-fail "uv_build >=0.8.3, <0.12.0" "uv_build"
+      '';
+
       build-system = [ uv-build ];
     };
 
@@ -81,6 +86,11 @@ buildPythonPackage (finalAttrs: {
     };
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build >=0.8.3, <0.12.0" "uv_build"
+  '';
+
   build-system = [ uv-build ];
 
   dependencies = [
@@ -96,11 +106,11 @@ buildPythonPackage (finalAttrs: {
   ++ lib.attrValues finalAttrs.passthru.schemas;
 
   optional-dependencies = {
-    all = [ pyjwt ];
-    jwt = [ pyjwt ];
-    auth-app = [ pyjwt ];
+    all = [ pyjwt ] ++ pyjwt.optional-dependencies.crypto;
+    jwt = [ pyjwt ] ++ pyjwt.optional-dependencies.crypto;
+    auth-app = [ pyjwt ] ++ pyjwt.optional-dependencies.crypto;
     auth-oauth-device = [ ];
-    auth = [ pyjwt ];
+    auth = [ pyjwt ] ++ pyjwt.optional-dependencies.crypto;
   };
 
   nativeCheckInputs = [
