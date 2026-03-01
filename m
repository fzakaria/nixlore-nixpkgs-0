From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-scheduler-hook: fix broken symlink to lib
Date: Sun, 01 Mar 2026 15:47:41 +0000
Message-ID: <495541.patch.cfcc6c9cd300@nixpkgs.nixlore.dev>
In-Reply-To: <495541@nixpkgs.nixlore.dev>
References: <495541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495541/commits/cfcc6c9cd300f969903b6ea27dce68850fac6c99
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/ni/nix-scheduler-hook/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-scheduler-hook/package.nix b/pkgs/by-name/ni/nix-scheduler-hook/package.nix
index a5135748dced..2629690dab9a 100644
--- a/pkgs/by-name/ni/nix-scheduler-hook/package.nix
+++ b/pkgs/by-name/ni/nix-scheduler-hook/package.nix
@@ -69,7 +69,8 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     mv nsh $out/bin
     mkdir -p $out/lib
-    mv subprojects/restclient-cpp/librestclient_cpp.so $out/lib
+    shopt -s extglob
+    mv subprojects/restclient-cpp/librestclient_cpp.so!(*p) $out/lib
   '';
 
   meta = {
