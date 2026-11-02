From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] mullvad-browser: 15.0.26 -> 16.0
Date: Mon, 02 Nov 2026 13:11:22 +0000
Message-ID: <582228.patch.a5e7ecce1bf1@nixpkgs.nixlore.dev>
In-Reply-To: <582228@nixpkgs.nixlore.dev>
References: <582228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582228/commits/a5e7ecce1bf1a81109899aa8faf35aa82ab6bd50
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mb changelog: https://gitlab.torproject.org/tpo/applications/tor-browser-build/-/raw/mb-16.0-build1/projects/browser/Bundle-Data/Docs-MB/ChangeLog.txt
firefox esr: https://www.firefox.com/en-US/firefox/153.6.0/releasenotes/
firefox security advisories: https://www.mozilla.org/en-US/security/advisories/mfsa2026-120/

it's that time! this release notably brings us up to firefox 153 ESR,
as well as adding support for aarch64-linux.

(cherry picked from commit 7903c2ed9e3710115f90ea3dfbce4f7a7af13d0e)
---
 pkgs/by-name/mu/mullvad-browser/package.nix | 20 ++++++++++++++++----
 pkgs/by-name/mu/mullvad-browser/update.nix  |  2 +-
 pkgs/by-name/to/tor-browser/package.nix     |  4 ++--
 3 files changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
index 9a560c0de02c..728a9025a5e4 100644
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ b/pkgs/by-name/mu/mullvad-browser/package.nix
@@ -40,7 +40,7 @@
   libGL,
 
   mediaSupport ? true,
-  ffmpeg_7,
+  ffmpeg_8,
 
   audioSupport ? mediaSupport,
 
@@ -94,10 +94,10 @@ let
     ++ lib.optionals pipewireSupport [ pipewire ]
     ++ lib.optionals pulseaudioSupport [ libpulseaudio ]
     ++ lib.optionals libvaSupport [ libva ]
-    ++ lib.optionals mediaSupport [ ffmpeg_7 ]
+    ++ lib.optionals mediaSupport [ ffmpeg_8 ]
   );
 
-  version = "15.0.26";
+  version = "16.0";
 
   sources = {
     x86_64-linux = fetchurl {
@@ -109,7 +109,19 @@ let
         "https://tor.eff.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
         "https://tor.calyxinstitute.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
       ];
-      hash = "sha256-MKkfpXnigxoyCEHwhhMT/aj7XncmdUmARpWWaN4ngHk=";
+      hash = "sha256-qlccbcAKrSFK+akuQU86a9nhITm0gZ9a8vOqqj2fSqM=";
+    };
+
+    aarch64-linux = fetchurl {
+      urls = [
+        "https://cdn.mullvad.net/browser/${version}/mullvad-browser-linux-aarch64-${version}.tar.xz"
+        "https://github.com/mullvad/mullvad-browser/releases/download/${version}/mullvad-browser-linux-aarch64-${version}.tar.xz"
+        "https://archive.torproject.org/tor-package-archive/mullvadbrowser/${version}/mullvad-browser-linux-aarch64-${version}.tar.xz"
+        "https://dist.torproject.org/mullvadbrowser/${version}/mullvad-browser-linux-aarch64-${version}.tar.xz"
+        "https://tor.eff.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-aarch64-${version}.tar.xz"
+        "https://tor.calyxinstitute.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-aarch64-${version}.tar.xz"
+      ];
+      hash = "sha256-f9pB/+TC1zKlRPVQku9IMSjCJKKqRoDYY+eTx14Ds9k=";
     };
   };
 
diff --git a/pkgs/by-name/mu/mullvad-browser/update.nix b/pkgs/by-name/mu/mullvad-browser/update.nix
index 16cfdb2cc197..f07468308b9c 100644
--- a/pkgs/by-name/mu/mullvad-browser/update.nix
+++ b/pkgs/by-name/mu/mullvad-browser/update.nix
@@ -61,7 +61,7 @@ writeShellScript "update-${pname}" ''
 
   declare -A platforms=(
     ['x86_64-linux']='linux-x86_64'
-    ['i686-linux']='linux-i686'
+    ['aarch64-linux']='linux-aarch64'
   )
 
   for platform in ${lib.escapeShellArgs meta.platforms}; do
diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index a4a9c60de547..87931f5ab6a3 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -286,8 +286,8 @@ stdenv.mkDerivation rec {
     # here, these paths end up being written to the torrc in the user's
     # state dir.
     cat >>TorBrowser/Tor/torrc-defaults <<EOF
-    GeoIPFile $TBB_IN_STORE/TorBrowser/Data/Tor/geoip
-    GeoIPv6File $TBB_IN_STORE/TorBrowser/Data/Tor/geoip6
+    GeoIPFile $TBB_IN_STORE/TorBrowser/Tor/geoip
+    GeoIPv6File $TBB_IN_STORE/TorBrowser/Tor/geoip6
     EOF
 
     mkdir -p $out/bin
