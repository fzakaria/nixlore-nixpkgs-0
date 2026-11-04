From: =?utf-8?q?Mustafa_=C3=87al=C4=B1=C5=9Fkan?= <muscaln@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omnissa-horizon-client: 2606 -> 2609
Date: Wed, 04 Nov 2026 07:32:20 +0000
Message-ID: <583030.patch.51d55402f8e6@nixpkgs.nixlore.dev>
In-Reply-To: <583030@nixpkgs.nixlore.dev>
References: <583030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583030/commits/51d55402f8e69966003fd94d6ae0313f1e249a0a
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omnissa-horizon-client/package.nix | 8 ++++----
 pkgs/by-name/om/omnissa-horizon-client/update.sh   | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/om/omnissa-horizon-client/package.nix b/pkgs/by-name/om/omnissa-horizon-client/package.nix
index 326a695f2683..5e1e4ebc0fba 100644
--- a/pkgs/by-name/om/omnissa-horizon-client/package.nix
+++ b/pkgs/by-name/om/omnissa-horizon-client/package.nix
@@ -14,7 +14,7 @@
   configText ? "",
 }:
 let
-  version = "2606";
+  version = "2609";
 
   sysArch =
     if stdenv.hostPlatform.system == "x86_64-linux" then
@@ -72,8 +72,8 @@ let
     pname = "omnissa-horizon-files";
     inherit version;
     src = fetchurl {
-      url = "https://download3.omnissa.com/software/CART27FQ2_LIN_2606_TARBALL/Omnissa-Horizon-Client-Linux-2606-8.19.0-32216036411.tar.gz";
-      hash = "sha256-5kpZAPeiY4R3a8WRLLjWLndWXGhqrg7rC4d6EBoC2Ao=";
+      url = "https://download3.omnissa.com/software/CART27FQ3_LIN_2609_TARBALL/Omnissa-Horizon-Client-Linux-2609-8.20.0-39006907675.tar.gz";
+      hash = "sha256-wfbJ3gwrxc/iE70Ky9snrejS4UXhTFG1sg+dBQOTkbk=";
     };
     nativeBuildInputs = [ makeWrapper ];
     installPhase = ''
@@ -121,7 +121,6 @@ let
           glib
           gst_all_1.gst-plugins-base
           gst_all_1.gstreamer
-          gtk2
           gtk3-x11
           harfbuzz
           liberation_ttf
@@ -151,6 +150,7 @@ let
           omnissaHorizonClientFiles
           pango
           pcsclite
+          pipewire
           pixman
           udev
           zlib
diff --git a/pkgs/by-name/om/omnissa-horizon-client/update.sh b/pkgs/by-name/om/omnissa-horizon-client/update.sh
index bbda0fc1592d..a253923fd7ff 100755
--- a/pkgs/by-name/om/omnissa-horizon-client/update.sh
+++ b/pkgs/by-name/om/omnissa-horizon-client/update.sh
@@ -2,7 +2,7 @@
 #!nix-shell -p curl -p jq -p common-updater-scripts -i bash
 set -e
 
-entryPointURL='https://customerconnect.omnissa.com/channel/public/api/v1.0/products/getRelatedDLGList?locale=en_US&category=desktop_end_user_computing&product=omnissa_horizon_clients&version=8&dlgType=PRODUCT_BINARY'
+entryPointURL='https://customerconnect.omnissa.com/channel/public/api/v1.0/products/getRelatedDLGList?locale=en_US&category=virtual_desktop_and_apps&product=omnissa_horizon_clients&version=8&dlgType=PRODUCT_BINARY'
 
 function getTarballMetaUrl {
     curl "$entryPointURL" | jq -r '
