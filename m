From: "NCBlizzard" <173630231+NCBlizzard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] apollo: use correct nixpkgs attr names and module-list order
Date: Mon, 07 Sep 2026 09:28:59 +0000
Message-ID: <560817.patch.462b21aaff06@nixpkgs.nixlore.dev>
In-Reply-To: <560817@nixpkgs.nixlore.dev>
References: <560817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560817/commits/462b21aaff062ddd85e2f6a51742050855d1ae9e
X-GitHub-Login: AIBlizzard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- libx11/libxext/libxfixes/libxrandr are lowercase in nixpkgs
- move services/networking/apollo.nix to its keep-sorted position
---
 nixos/modules/module-list.nix      |  2 +-
 pkgs/by-name/ap/apollo/package.nix | 16 ++++++++--------
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b4b644abc10c..91c3b0acce30 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1163,6 +1163,7 @@
   ./services/networking/alice-lg.nix
   ./services/networking/amuled.nix
   ./services/networking/anubis.nix
+  ./services/networking/apollo.nix
   ./services/networking/aria2.nix
   ./services/networking/asterisk.nix
   ./services/networking/atalkd.nix
@@ -1456,7 +1457,6 @@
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
