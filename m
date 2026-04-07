From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.afdko: remove ~65 MB of unnecessary tests, cache and source code
Date: Tue, 07 Apr 2026 03:56:42 +0000
Message-ID: <507473.patch.078aa6be3452@nixpkgs.nixlore.dev>
In-Reply-To: <507473@nixpkgs.nixlore.dev>
References: <507473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507473/commits/078aa6be34523923038c31b6d9a8f837ac28d788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/afdko/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
index a2bb7f770f32..c1df13372fc1 100644
--- a/pkgs/development/python-modules/afdko/default.nix
+++ b/pkgs/development/python-modules/afdko/default.nix
@@ -100,13 +100,19 @@ buildPythonPackage (finalAttrs: {
   ++ fonttools.optional-dependencies.unicode
   ++ fonttools.optional-dependencies.woff;
 
+  postInstall = ''
+    # clean up the install directory
+    # 5.0.0 release revamps the build system and hopefully makes this unnecessary
+    rm -r $out/{_skbuild,c,tests}
+  '';
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   preCheck = ''
     export PATH=$PATH:$out/bin
 
     # Remove build artifacts to prevent them from messing with the tests
-    rm -rf _skbuild
+    rm -r _skbuild
   '';
 
   disabledTests = [
