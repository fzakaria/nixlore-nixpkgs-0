From: "ceridwen15" <ceridwen@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroshare: fix desktop entry
Date: Thu, 27 Aug 2026 06:14:48 +0000
Message-ID: <556929.patch.2ccccbb040eb@nixpkgs.nixlore.dev>
In-Reply-To: <556929@nixpkgs.nixlore.dev>
References: <556929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556929/commits/2ccccbb040eb9153a461c04b02e60cc2fe55f6c4
X-GitHub-Login: NonsensicalNickname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroshare/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/re/retroshare/package.nix b/pkgs/by-name/re/retroshare/package.nix
index dc164b52c6f0..de45273237a2 100644
--- a/pkgs/by-name/re/retroshare/package.nix
+++ b/pkgs/by-name/re/retroshare/package.nix
@@ -107,6 +107,10 @@ stdenv.mkDerivation rec {
   postInstall = ''
     # BT DHT bootstrap
     cp libbitdht/src/bitdht/bdboot.txt $out/share/retroshare
+
+    substituteInPlace $out/share/applications/retroshare.desktop \
+      --replace-fail "/usr/bin/retroshare" "retroshare" \
+      --replace-fail "/usr/share/pixmaps/retroshare.xpm" "retroshare"
   '';
 
   meta = {
