From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnuradioPackages.osmosdr: fix build with boost 1.89
Date: Tue, 03 Mar 2026 19:58:48 +0000
Message-ID: <496315.patch.a1464b10aefe@nixpkgs.nixlore.dev>
In-Reply-To: <496315@nixpkgs.nixlore.dev>
References: <496315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496315/commits/a1464b10aefe8d410600926895bcbcaf3a17b5a0
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/gnuradio-modules/osmosdr/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/gnuradio-modules/osmosdr/default.nix b/pkgs/development/gnuradio-modules/osmosdr/default.nix
index a1fbe4e7cc46..8751efdeae4f 100644
--- a/pkgs/development/gnuradio-modules/osmosdr/default.nix
+++ b/pkgs/development/gnuradio-modules/osmosdr/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   mkDerivation,
   fetchgit,
+  fetchpatch,
   gnuradio,
   cmake,
   pkg-config,
@@ -34,6 +35,15 @@ mkDerivation rec {
     hash = "sha256-jCUzBY1pYiEtcRQ97t9F6uEMVYw2NU0eoB5Xc2H6pGQ=";
   };
 
+  patches = [
+    # Fixes build with boost 1.89, see:
+    # https://github.com/osmocom/gr-osmosdr/pull/29
+    (fetchpatch {
+      url = "https://github.com/osmocom/gr-osmosdr/commit/06249f1f0930aa553ef8877b50503b9f5c77b4a0.patch";
+      hash = "sha256-ofjuDvTT2PzRTR6UWchTQzmr9a83ka5TfUdlCBe4Is0=";
+    })
+  ];
+
   disabled = gnuradioAtLeast "3.11";
 
   outputs = [
