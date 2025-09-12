From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/55] rofi: fix cross compilation
Date: Fri, 12 Sep 2025 07:45:56 +0000
Message-ID: <442290.patch.6887956e773b@nixpkgs.nixlore.dev>
In-Reply-To: <442290@nixpkgs.nixlore.dev>
References: <442290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442290/commits/6887956e773b919ad7b90fa28e477ed833d8ea92
X-GitHub-Login: marcusramberg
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
