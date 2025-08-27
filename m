From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] _0xproto: add No-Ligatures variant
Date: Wed, 27 Aug 2025 18:54:29 +0000
Message-ID: <437619.patch.6fae09968fa0@nixpkgs.nixlore.dev>
In-Reply-To: <437619@nixpkgs.nixlore.dev>
References: <437619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437619/commits/6fae09968fa007b1d606ccaff16f12c6a281e98b
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This variant was introduced in v2.400
---
 pkgs/by-name/_0/_0xproto/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_0/_0xproto/package.nix b/pkgs/by-name/_0/_0xproto/package.nix
index 3bfa7ce0605b..8555c5704d59 100644
--- a/pkgs/by-name/_0/_0xproto/package.nix
+++ b/pkgs/by-name/_0/_0xproto/package.nix
@@ -18,10 +18,12 @@ stdenvNoCC.mkDerivation rec {
       stripRoot = false;
     };
 
+  # Exclude files in ZxProto/. The fonts are identical, with only the filenames changed.:
+  # https://github.com/0xType/0xProto/pull/112
   installPhase = ''
     runHook preInstall
-    install -Dm644 -t $out/share/fonts/opentype/ *.otf
-    install -Dm644 -t $out/share/fonts/truetype/ *.ttf
+    install -Dm644 -t $out/share/fonts/opentype/ *.otf ./No-Ligatures/*-NL.otf
+    install -Dm644 -t $out/share/fonts/truetype/ *.ttf ./No-Ligatures/*-NL.ttf
     runHook postInstall
   '';
 
