From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zrc: 2.3h -> 2.7
Date: Tue, 24 Mar 2026 11:48:46 +0000
Message-ID: <503027.patch.3738e8946bae@nixpkgs.nixlore.dev>
In-Reply-To: <503027@nixpkgs.nixlore.dev>
References: <503027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503027/commits/3738e8946bae49a6a59a8e19196620cc05f45fa6
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Edd12321/zrc/compare/v2.3h...v2.7
---
 pkgs/by-name/zr/zrc/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zr/zrc/package.nix b/pkgs/by-name/zr/zrc/package.nix
index 938a7f8d7ebb..aa98151fd37b 100644
--- a/pkgs/by-name/zr/zrc/package.nix
+++ b/pkgs/by-name/zr/zrc/package.nix
@@ -8,15 +8,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zrc";
-  version = "2.3h";
+  version = "2.7";
 
   src = fetchFromGitHub {
     owner = "Edd12321";
     repo = "zrc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3DGXVQ1HWRsfe4AHjN0Rm4JEIlzr4fhvNvPIKIZbI5Q=";
+    hash = "sha256-zhSrLzC4dCfx6Y7xc/yZHj+8EQd0senY7TWJ6S3Atf8=";
   };
 
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail '$(DESTDIR)/etc' '$(DESTDIR)$(PREFIX)/etc'
+  '';
+
   nativeBuildInputs = [
     bison
     flex
