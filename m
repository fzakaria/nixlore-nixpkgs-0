From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkcl: fix build by setting std=gnu17
Date: Sat, 03 Jan 2026 13:21:36 +0000
Message-ID: <476591.patch.5d33c7ef3d73@nixpkgs.nixlore.dev>
In-Reply-To: <476591@nixpkgs.nixlore.dev>
References: <476591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476591/commits/5d33c7ef3d73ecd61a69b589e9667ff05752eb7c
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mkcl/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/mkcl/default.nix b/pkgs/development/compilers/mkcl/default.nix
index 58f36ab4a180..f5466bf43c59 100644
--- a/pkgs/development/compilers/mkcl/default.nix
+++ b/pkgs/development/compilers/mkcl/default.nix
@@ -58,8 +58,12 @@ stdenv.mkDerivation rec {
     )
   '';
 
+  env = {
+    NIX_CFLAGS_COMPILE = "-std=gnu17";
+  };
+
   postInstall = ''
-    wrapProgram $out/bin/mkcl --prefix PATH : "${gcc}/bin"
+    wrapProgram $out/bin/mkcl --prefix PATH : "${gcc}/bin" --set-default LANG "C.UTF-8"
   '';
 
   enableParallelBuilding = true;
