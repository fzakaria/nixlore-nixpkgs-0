From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firefox-devedition-unwrapped: 161.0b2 -> 162.0b4
Date: Mon, 30 Nov 2026 21:09:25 +0000
Message-ID: <595795.patch.b7a050f939da@nixpkgs.nixlore.dev>
In-Reply-To: <595795@nixpkgs.nixlore.dev>
References: <595795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595795/commits/b7a050f939da0396615805b102d3cae73c87e0e9
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../firefox/packages/firefox-devedition.nix      | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
index dc685a9bc861..d767ded41c5f 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
@@ -10,12 +10,12 @@
 (buildMozillaMach rec {
   pname = "firefox-devedition";
   binaryName = "firefox-devedition";
-  version = "161.0b2";
+  version = "162.0b4";
   applicationName = "Firefox Developer Edition";
   branding = "browser/branding/aurora";
   src = fetchurl {
     url = "mirror://mozilla/devedition/releases/${version}/source/firefox-${version}.source.tar.xz";
-    sha512 = "b0ec25cb5b93f3a9070320601b28f1b223c0295847341ed973f725b9421ef303f53c32e60cf9eba40d870221056f7a640b463645d0af0028009e9c5a69d91465";
+    sha512 = "16a6bcec5de747c37a8d43b152755f7a250aef25f0aff5c66f17ed5d92e4f8c8f69454bbfe538a2d8e06cc002fe1db86443183e7fd416f7e17fe03e9b1831cd2";
   };
 
   # buildMozillaMach sets MOZ_APP_REMOTINGNAME during configuration, but
@@ -56,6 +56,14 @@
     baseUrl = "https://archive.mozilla.org/pub/devedition/releases/";
   };
 }).override
-  {
+  (prevArgs: {
     enableAddonSigning = false;
-  }
+    ${if lib.versionOlder prevArgs.nss_latest.version "3.134" then "nss_latest" else null} =
+      prevArgs.nss_latest.overrideAttrs
+        (prevAttrs: {
+          version = "3.134";
+          src = prevAttrs.src.override {
+            hash = "sha256-xTAKUzXyPcuLiDZxIixd0/WOaH785MAS6CaypZonM08=";
+          };
+        });
+  })
