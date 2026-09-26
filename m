From: "Jan Solanti" <jhs@psonet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hostapd: apply security advisory 2026-1 patches for 2.11
Date: Sat, 26 Sep 2026 01:36:39 +0000
Message-ID: <567029.patch.170761dbd860@nixpkgs.nixlore.dev>
In-Reply-To: <567029@nixpkgs.nixlore.dev>
References: <567029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567029/commits/170761dbd86055033395fce75a6a849ee8feab08
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: master updated to 2.12 (breaking config change)
---
 pkgs/by-name/ho/hostapd/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ho/hostapd/package.nix b/pkgs/by-name/ho/hostapd/package.nix
index 1d6b53f4c8a0..08dd0adfb6b8 100644
--- a/pkgs/by-name/ho/hostapd/package.nix
+++ b/pkgs/by-name/ho/hostapd/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   pkg-config,
   libnl,
   openssl,
@@ -26,12 +27,24 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   patches = [
-    (fetchurl {
+    (fetchpatch {
       # Note: fetchurl seems to be unhappy with openwrt git
       # server's URLs containing semicolons. Using the github mirror instead.
       url = "https://raw.githubusercontent.com/openwrt/openwrt/eefed841b05c3cd4c65a78b50ce0934d879e6acf/package/network/services/hostapd/patches/300-noscan.patch";
       sha256 = "08p5frxhpq1rp2nczkscapwwl8g9nc4fazhjpxic5bcbssc3sb00";
     })
+
+    # Security advisory 2026-1 patches for hostapd 2.11.
+    # Patches 2,3 and 5 are omitted here as they are exclusive to wpa_supplicant
+    # Details: https://w1.fi/security/2026-1/
+    (fetchpatch {
+      url = "https://w1.fi/security/2026-1/0001-AP-MLD-Fix-link-ID-validation-in-Basic-MLE-parsing.patch";
+      hash = "sha256-mi4n9kR8CKwwIr1bBjmTZDwM3ohc+E3ITT9z8FwDFQI=";
+    })
+    (fetchpatch {
+      url = "https://w1.fi/security/2026-1/0004-AP-MLD-Verify-AP-MLD-link-ID-validity-before-updatin.patch";
+      hash = "sha256-Kw1xJUpVrZofPlHRzjNm/sVqkEyww342nL1g/BncX1U=";
+    })
   ];
 
   outputs = [
