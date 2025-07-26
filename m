From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pr-tracker: 1.8.0 -> 1.9.0
Date: Sat, 26 Jul 2025 12:00:24 +0000
Message-ID: <428583.patch.1ad02c427881@nixpkgs.nixlore.dev>
In-Reply-To: <428583@nixpkgs.nixlore.dev>
References: <428583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428583/commits/1ad02c42788180ba2685a20c6aceb3923e1bdc89
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pr-tracker/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pr/pr-tracker/package.nix b/pkgs/by-name/pr/pr-tracker/package.nix
index eca555ba8d4f..253d3a874c42 100644
--- a/pkgs/by-name/pr/pr-tracker/package.nix
+++ b/pkgs/by-name/pr/pr-tracker/package.nix
@@ -4,25 +4,21 @@
   fetchzip,
   openssl,
   pkg-config,
-  systemd,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "pr-tracker";
-  version = "1.8.0";
+  version = "1.9.0";
 
   src = fetchzip {
     url = "https://git.qyliss.net/pr-tracker/snapshot/pr-tracker-${version}.tar.xz";
-    hash = "sha256-Trn+ogRNR23j2S+82ZqeWIZriUZ/Lv7khGBo0aiYutU=";
+    hash = "sha256-8ZA+FjTO/8GdzYFskz8G0ihxtddsiZ9W44cXbExllZE=";
   };
 
-  cargoHash = "sha256-63Y/BXmFRbrTUBtUNP1iEk+cvSxDJG/bp8mBWQbQsh0=";
+  cargoHash = "sha256-dFyJX2X+bR3h/opAETTJpvy1vDAmBYQ/gq4ywVRnWaM=";
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    openssl
-    systemd
-  ];
+  buildInputs = [ openssl ];
 
   meta = {
     changelog = "https://git.qyliss.net/pr-tracker/plain/NEWS?h=${version}";
@@ -31,7 +27,7 @@ rustPlatform.buildRustPackage rec {
       A web server that displays the path a Nixpkgs pull request will take
       through the various release channels.
     '';
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     homepage = "https://git.qyliss.net/pr-tracker";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
