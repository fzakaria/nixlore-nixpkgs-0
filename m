From: "NCBlizzard" <173630231+NCBlizzard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] apollo: use correct nixpkgs attr names and module-list order
Date: Tue, 08 Sep 2026 13:22:46 +0000
Message-ID: <561261.patch.aab5f73ab85b@nixpkgs.nixlore.dev>
In-Reply-To: <561261@nixpkgs.nixlore.dev>
References: <561261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561261/commits/aab5f73ab85b3bd5b43045cc02daf09c3b9703bc
X-GitHub-Login: AIBlizzard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- libx11/libxext/libxfixes/libxrandr are lowercase in nixpkgs
- move services/networking/apollo.nix to its keep-sorted position

Assisted-by: Hermes Agent (Nous Research), Qwen 3.8
---
 nixos/modules/module-list.nix      |  2 +-
 pkgs/by-name/ap/apollo/package.nix | 16 ++++++++--------
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c1d229fa71ac..6e53203fd2e6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1170,6 +1170,7 @@
   ./services/networking/alice-lg.nix
   ./services/networking/amuled.nix
   ./services/networking/anubis.nix
+  ./services/networking/apollo.nix
   ./services/networking/aria2.nix
   ./services/networking/asterisk.nix
   ./services/networking/atalkd.nix
@@ -1465,7 +1466,6 @@
   ./services/networking/stubby.nix
   ./services/networking/stunnel.nix
   ./services/networking/sunshine.nix
-  ./services/networking/apollo.nix
   ./services/networking/supplicant.nix
   ./services/networking/supybot.nix
   ./services/networking/suricata/default.nix
diff --git a/pkgs/by-name/ap/apollo/package.nix b/pkgs/by-name/ap/apollo/package.nix
index 068b0182deff..4cc82fb8c40a 100644
--- a/pkgs/by-name/ap/apollo/package.nix
+++ b/pkgs/by-name/ap/apollo/package.nix
@@ -19,10 +19,10 @@
   libgbm,
   libopus,
   libva,
-  libX11,
-  libXext,
-  libXfixes,
-  libXrandr,
+  libx11,
+  libxext,
+  libxfixes,
+  libxrandr,
   miniupnpc,
   nlohmann_json,
   numactl,
@@ -146,10 +146,10 @@ stdenv'.mkDerivation (finalAttrs: {
     libgbm
     libopus
     libva
-    libX11
-    libXext
-    libXfixes
-    libXrandr
+    libx11
+    libxext
+    libxfixes
+    libxrandr
     miniupnpc
     nlohmann_json
     numactl
