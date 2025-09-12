From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi: fix cross compilation
Date: Fri, 12 Sep 2025 04:23:49 +0000
Message-ID: <442273.patch.95f48de13357@nixpkgs.nixlore.dev>
In-Reply-To: <442273@nixpkgs.nixlore.dev>
References: <442273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442273/commits/95f48de13357e06ef10d03fcee5122af3f905c76
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

move the `wayland-*` inputs to the buildInputs/nativeBuildInputs as
appropriate, using the old `rofi-wayland` package as a reference
(see deleted lines from 188b91103b59ec731f4897c6503ba87da9886d59).
---
 pkgs/applications/misc/rofi/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
index 87f74bd6075c..4524d3fab92a 100644
--- a/pkgs/applications/misc/rofi/default.nix
+++ b/pkgs/applications/misc/rofi/default.nix
@@ -62,6 +62,10 @@ stdenv.mkDerivation rec {
     ninja
     pandoc
     pkg-config
+  ]
+  ++ lib.optionals waylandSupport [
+    wayland-protocols
+    wayland-scanner
   ];
   buildInputs = [
     cairo
@@ -76,7 +80,6 @@ stdenv.mkDerivation rec {
   ++ lib.optionals waylandSupport [
     wayland
     wayland-protocols
-    wayland-scanner
   ]
   ++ lib.optionals x11Support [
     libxcb
