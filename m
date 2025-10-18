From: =?utf-8?q?J=C3=A9r=C3=B4me_Prudent?= <jprudent@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wgnord: 0.2.1 -> 0.2.2
Date: Sat, 18 Oct 2025 12:20:50 +0000
Message-ID: <453208.patch.e527e11fa6ae@nixpkgs.nixlore.dev>
In-Reply-To: <453208@nixpkgs.nixlore.dev>
References: <453208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453208/commits/e527e11fa6aee1905fe2c349c335f0b2cc66f311
X-GitHub-Login: jprudent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wg/wgnord/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wg/wgnord/package.nix b/pkgs/by-name/wg/wgnord/package.nix
index 87bb9c2c984c..7bb69488db7b 100644
--- a/pkgs/by-name/wg/wgnord/package.nix
+++ b/pkgs/by-name/wg/wgnord/package.nix
@@ -14,7 +14,7 @@
 
 resholve.mkDerivation rec {
   pname = "wgnord";
-  version = "0.2.1";
+  version = "0.2.2";
 
   src = fetchFromGitHub {
     owner = "phirecc";
@@ -26,7 +26,8 @@ resholve.mkDerivation rec {
   postPatch = ''
     substituteInPlace wgnord \
       --replace '$conf_dir/countries.txt' "$out/share/countries.txt" \
-      --replace '$conf_dir/countries_iso31662.txt' "$out/share/countries_iso31662.txt"
+      --replace '$conf_dir/countries_iso31662.txt' "$out/share/countries_iso31662.txt" \
+      --replace '$conf_dir/template.conf' "$out/share/template.conf"
   '';
 
   dontBuild = true;
@@ -35,6 +36,7 @@ resholve.mkDerivation rec {
     install -Dm 755 wgnord -t $out/bin/
     install -Dm 644 countries.txt -t $out/share/
     install -Dm 644 countries_iso31662.txt -t $out/share/
+    install -Dm 644 template.conf -t $out/share/
   '';
 
   solutions.default = {
