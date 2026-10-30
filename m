From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiny-rdm: enable structuredAttrs
Date: Fri, 30 Oct 2026 10:07:11 +0000
Message-ID: <580905.patch.f2d9a30630c9@nixpkgs.nixlore.dev>
In-Reply-To: <580905@nixpkgs.nixlore.dev>
References: <580905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580905/commits/f2d9a30630c950029a81a3988e82f2a0e6739cbb
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiny-rdm/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ti/tiny-rdm/package.nix b/pkgs/by-name/ti/tiny-rdm/package.nix
index acfac3947220..81c3c5bbc7f8 100644
--- a/pkgs/by-name/ti/tiny-rdm/package.nix
+++ b/pkgs/by-name/ti/tiny-rdm/package.nix
@@ -19,6 +19,8 @@ buildGoModule (finalAttrs: {
   pname = "tiny-rdm";
   version = "1.2.7";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "tiny-craft";
     repo = "tiny-rdm";
@@ -33,13 +35,14 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-DaD/NM1ZNVt0X/CJuaGfHqeS9ySTWFd0y5bzog6Yn+E=";
 
+  npmDeps = fetchNpmDeps {
+    src = "${finalAttrs.src}/frontend";
+    hash = "sha256-DUYUk4OK5UWDanSR5hSVDYloYX4fYD41omYThzi/700=";
+  };
+  npmRoot = "frontend";
+
   env = {
     CGO_ENABLED = 1;
-    npmDeps = fetchNpmDeps {
-      src = "${finalAttrs.src}/frontend";
-      hash = "sha256-DUYUk4OK5UWDanSR5hSVDYloYX4fYD41omYThzi/700=";
-    };
-    npmRoot = "frontend";
   };
 
   nativeBuildInputs = [
