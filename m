From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/42] zapfast: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:52 +0000
Message-ID: <574150.patch.ea74045fb1c1@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/ea74045fb1c121ccdf0581f115015c20803e1e6e
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/za/zapfast/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/za/zapfast/package.nix b/pkgs/by-name/za/zapfast/package.nix
index 48aacdff553b..d6298ddf807a 100644
--- a/pkgs/by-name/za/zapfast/package.nix
+++ b/pkgs/by-name/za/zapfast/package.nix
@@ -92,6 +92,9 @@ rustPlatform.buildRustPackage rec {
 
       install -Dm644 packaging/icons/zapfast.svg \
         $out/share/icons/hicolor/scalable/apps/zapfast.svg
+
+      install -Dm644 packaging/flatpak/rocks.zapfast.ZapFast.metainfo.xml \
+        -t $out/share/metainfo
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       app="$out/Applications/ZapFast.app/Contents"
