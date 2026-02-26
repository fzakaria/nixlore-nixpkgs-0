From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireshark: add brotli support
Date: Thu, 26 Feb 2026 17:48:54 +0000
Message-ID: <494439.patch.ab04f0590878@nixpkgs.nixlore.dev>
In-Reply-To: <494439@nixpkgs.nixlore.dev>
References: <494439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494439/commits/ab04f059087870f0ff7abd8a80e16530311678bd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently if wireshark-qt is used, wireshark will have brotli support, as
Qt propagated deps seems to be leaking. This changes so that
brotli support is explicitly added, ie. it works in wireshark-cli as well.

(cherry picked from commit a94081e38255ae3204d518499e933ed663bbe036)
---
 pkgs/applications/networking/sniffers/wireshark/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
index 338fb7055b78..9d5a98ac5f1a 100644
--- a/pkgs/applications/networking/sniffers/wireshark/default.nix
+++ b/pkgs/applications/networking/sniffers/wireshark/default.nix
@@ -47,6 +47,7 @@
   wrapGAppsHook3,
   zlib-ng,
   zstd,
+  brotli,
 
   withQt ? true,
   qt6 ? null,
@@ -127,6 +128,7 @@ stdenv.mkDerivation rec {
     speexdsp
     zlib-ng
     zstd
+    brotli
   ]
   ++ lib.optionals withQt (
     with qt6;
