From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brscan4: Add passthru.saneBackendNames
Date: Tue, 01 Dec 2026 20:50:08 +0000
Message-ID: <596254.patch.e91a606c5b65@nixpkgs.nixlore.dev>
In-Reply-To: <596254@nixpkgs.nixlore.dev>
References: <596254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596254/commits/e91a606c5b655c19f62f868256caa12f166d92f8
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed since https://github.com/NixOS/nixpkgs/pull/582714.
---
 pkgs/by-name/br/brscan4/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/brscan4/package.nix b/pkgs/by-name/br/brscan4/package.nix
index 009232d7b969..36996a3e611e 100644
--- a/pkgs/by-name/br/brscan4/package.nix
+++ b/pkgs/by-name/br/brscan4/package.nix
@@ -87,9 +87,6 @@ stdenv.mkDerivation rec {
       "$out/bin/brsaneconfig4" \
       --set LD_PRELOAD $preload
 
-    mkdir -p $out/etc/sane.d
-    echo "brother4" > $out/etc/sane.d/dll.conf
-
     mkdir -p $out/etc/udev/rules.d
     cp -p ${udevRules}/etc/udev/rules.d/*.rules \
       $out/etc/udev/rules.d
@@ -99,6 +96,8 @@ stdenv.mkDerivation rec {
   dontStrip = true;
   dontPatchELF = true;
 
+  passthru.saneBackendNames = [ "brother4" ];
+
   meta = {
     description = "Brother brscan4 sane backend driver";
     homepage = "http://www.brother.com";
