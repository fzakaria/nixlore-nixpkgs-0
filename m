From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] vhost-device-sound: fix cargoTestFlags/cargoBuildFlags for structuredAttrs
Date: Wed, 28 Jan 2026 11:18:56 +0000
Message-ID: <484699.patch.c2408bd27fce@nixpkgs.nixlore.dev>
In-Reply-To: <484699@nixpkgs.nixlore.dev>
References: <484699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484699/commits/c2408bd27fce41977376a42fee75a4519fcc175f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vh/vhost-device-sound/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vh/vhost-device-sound/package.nix b/pkgs/by-name/vh/vhost-device-sound/package.nix
index 6fc0353a715d..3d1f78dcca43 100644
--- a/pkgs/by-name/vh/vhost-device-sound/package.nix
+++ b/pkgs/by-name/vh/vhost-device-sound/package.nix
@@ -29,8 +29,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pipewire
   ];
 
-  cargoBuildFlags = "-p vhost-device-sound";
-  cargoTestFlags = "-p vhost-device-sound";
+  cargoBuildFlags = [
+    "--package"
+    "vhost-device-sound"
+  ];
+  cargoTestFlags = [
+    "--package"
+    "vhost-device-sound"
+  ];
 
   # Runs dbus-daemon, which tries to load config from /etc.
   doCheck = false;
