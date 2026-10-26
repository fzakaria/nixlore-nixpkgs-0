From: "reo101" <pavel.atanasov2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] waytator: group dependencies
Date: Mon, 26 Oct 2026 11:54:54 +0000
Message-ID: <579192.patch.8fd1fce3f651@nixpkgs.nixlore.dev>
In-Reply-To: <579192@nixpkgs.nixlore.dev>
References: <579192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579192/commits/8fd1fce3f651cfa8d3403f49dcab706c3ab34ed6
X-GitHub-Login: reo101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split the arguments into build tools, libraries and runtime tools.
---
 pkgs/by-name/wa/waytator/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wa/waytator/package.nix b/pkgs/by-name/wa/waytator/package.nix
index 88f99bb79496..789dec916120 100644
--- a/pkgs/by-name/wa/waytator/package.nix
+++ b/pkgs/by-name/wa/waytator/package.nix
@@ -1,25 +1,28 @@
 {
   lib,
-  gtk4,
   stdenv,
+  fetchFromGitHub,
+
   meson,
   ninja,
-  tesseract,
   pkg-config,
-  libadwaita,
   makeWrapper,
-  wl-clipboard,
-  fetchFromGitHub,
+  wayland-scanner,
+
+  gtk4,
   gtk4-layer-shell,
+  libadwaita,
   wayland-protocols,
-  wayland-scanner,
   ffmpeg,
   libdrm,
   pipewire,
   rubberband,
   libgbm,
   libGL,
+
+  wl-clipboard,
   gifski,
+  tesseract,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "waytator";
