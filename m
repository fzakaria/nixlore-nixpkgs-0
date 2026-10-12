From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orc: fix cross compilation
Date: Mon, 12 Oct 2026 23:58:40 +0000
Message-ID: <573421.patch.26ec971a8e4d@nixpkgs.nixlore.dev>
In-Reply-To: <573421@nixpkgs.nixlore.dev>
References: <573421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573421/commits/26ec971a8e4d7ad1c82f27c45812752d5fc71cbb
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need mesonEmulatorHook to provide an exe_wrapper to meson when
buildDevDoc is enabled.
---
 pkgs/by-name/or/orc/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/or/orc/package.nix b/pkgs/by-name/or/orc/package.nix
index 65ce5974e3c4..de84f842a94d 100644
--- a/pkgs/by-name/or/orc/package.nix
+++ b/pkgs/by-name/or/orc/package.nix
@@ -7,7 +7,11 @@
   meson,
   ninja,
   hotdoc,
-  buildDevDoc ? true,
+  buildDevDoc ?
+    lib.meta.availableOn stdenv.hostPlatform hotdoc
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
+  buildPackages,
+  mesonEmulatorHook,
 
   # for passthru.tests
   gnuradio,
@@ -55,6 +59,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals buildDevDoc [
     hotdoc
+  ]
+  ++ lib.optionals (buildDevDoc && !stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    mesonEmulatorHook
   ];
 
   # https://gitlab.freedesktop.org/gstreamer/orc/-/issues/41
