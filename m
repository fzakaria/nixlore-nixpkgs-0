From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireshark: add brotli support
Date: Fri, 30 Jan 2026 09:20:09 +0000
Message-ID: <485263.patch.a94081e38255@nixpkgs.nixlore.dev>
In-Reply-To: <485263@nixpkgs.nixlore.dev>
References: <485263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485263/commits/a94081e38255ae3204d518499e933ed663bbe036
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently if wireshark-qt is used, wireshark will have brotli support, as
Qt propagated deps seems to be leaking. This changes so that
brotli support is explicitly added, ie. it works in wireshark-cli as well.
---
 pkgs/applications/networking/sniffers/wireshark/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
index a965f4734fc5..2242fffc9785 100644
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
