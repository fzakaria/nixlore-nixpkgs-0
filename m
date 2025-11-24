From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayland-utils: 1.2.0 -> 1.3.0
Date: Mon, 24 Nov 2025 21:59:11 +0000
Message-ID: <464711.patch.86fa19ee8959@nixpkgs.nixlore.dev>
In-Reply-To: <464711@nixpkgs.nixlore.dev>
References: <464711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464711/commits/86fa19ee89599c948e19990c737decbcf870689d
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.freedesktop.org/wayland/wayland-utils/-/compare/1.2.0...1.3.0?from_project_id=7032
---
 pkgs/by-name/wa/wayland-utils/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wayland-utils/package.nix b/pkgs/by-name/wa/wayland-utils/package.nix
index 45e08d374eca..f6c773fa4e4c 100644
--- a/pkgs/by-name/wa/wayland-utils/package.nix
+++ b/pkgs/by-name/wa/wayland-utils/package.nix
@@ -9,15 +9,16 @@
   libdrm,
   wayland,
   wayland-protocols,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation rec {
   pname = "wayland-utils";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchurl {
     url = "https://gitlab.freedesktop.org/wayland/wayland-utils/-/releases/${version}/downloads/wayland-utils-${version}.tar.xz";
-    sha256 = "sha256-2SeMIlVFhogYAlQHUbzEJWkmK/gM2aybD9Ev9L0JqeQ=";
+    hash = "sha256-o50OZWF8auGG12jCI/VwYKOkNfb58C0DB0+UUxO/zw0=";
   };
 
   strictDeps = true;
@@ -34,6 +35,10 @@ stdenv.mkDerivation rec {
     wayland-protocols
   ];
 
+  passthru.updateScript = gitUpdater {
+    url = "https://gitlab.freedesktop.org/wayland/wayland-utils.git";
+  };
+
   meta = with lib; {
     description = "Wayland utilities (wayland-info)";
     longDescription = ''
