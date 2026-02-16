From: "Goldmensch" <pm@goldmensch.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jbang: Use --prefix instead of --set for PATH
Date: Mon, 16 Feb 2026 12:16:48 +0000
Message-ID: <491015.patch.e7695e231c93@nixpkgs.nixlore.dev>
In-Reply-To: <491015@nixpkgs.nixlore.dev>
References: <491015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491015/commits/e7695e231c93f0b4e4b2c22e13163c7ab32de968
X-GitHub-Login: Goldmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jb/jbang/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jb/jbang/package.nix b/pkgs/by-name/jb/jbang/package.nix
index 016581c9e6f2..501f3dbc8503 100644
--- a/pkgs/by-name/jb/jbang/package.nix
+++ b/pkgs/by-name/jb/jbang/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     cp -r . $out
     wrapProgram $out/bin/jbang \
       --set JAVA_HOME ${jdk} \
-      --set PATH ${
+      --prefix PATH ${
         lib.makeBinPath [
           (placeholder "out")
           coreutils
