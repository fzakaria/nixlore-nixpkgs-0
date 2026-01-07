From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustdesk: fix build
Date: Wed, 07 Jan 2026 18:30:49 +0000
Message-ID: <477828.patch.fc9fbbe90b74@nixpkgs.nixlore.dev>
In-Reply-To: <477828@nixpkgs.nixlore.dev>
References: <477828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477828/commits/fc9fbbe90b745aaa0e7f75624d3cee31a3a773b3
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixing same build errors as d639b220b06a865352bbeaf2e3deee5258c57480 did
for rustdesk-flutter in #475893.
---
 pkgs/by-name/ru/rustdesk/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
index c82c5dd04914..984957363d56 100644
--- a/pkgs/by-name/ru/rustdesk/package.nix
+++ b/pkgs/by-name/ru/rustdesk/package.nix
@@ -111,6 +111,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     xdotool
   ];
 
+  postPatch = ''
+    sed -e '1i #include <cstdint>' -i $cargoDepsCopy/webm-1.1.0/src/sys/libwebm/mkvparser/mkvparser.cc
+    sed -e '1i #include <cstdint>' -i $cargoDepsCopy/webm-sys-1.0.4/libwebm/mkvparser/mkvparser.cc
+  '';
+
   # Add static ui resources and libsciter to same folder as binary so that it
   # can find them.
   postInstall = ''
