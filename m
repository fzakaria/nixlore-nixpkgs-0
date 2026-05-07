From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gamescope: fix build with libinput 1.31
Date: Thu, 07 May 2026 16:33:56 +0000
Message-ID: <517752.patch.cc771b738b3b@nixpkgs.nixlore.dev>
In-Reply-To: <517752@nixpkgs.nixlore.dev>
References: <517752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517752/commits/cc771b738b3b27b81953a52d7c2c2f389b3c15d3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gamescope/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index 9247e3aa5697..fe65994b2373 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -84,6 +84,14 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/ValveSoftware/gamescope/commit/4ce1a91fb219f570b0871071a2ec8ac97d90c0bc.diff";
       hash = "sha256-O358ScIIndfkc1S0A8g2jKvFWoCzcXB/g6lRJamqOI4=";
     })
+
+    # Backport upstream patch for wlroots fixing build with libinput 1.31
+    (fetchpatch {
+      url = "https://github.com/misyltoad/wlroots/compare/54e844748029d4874e14d0c086d50092c04c8899...c08d99437ec8bb56a703f04ad1ef199502c62d10.diff";
+      stripLen = 1;
+      extraPrefix = "subprojects/wlroots/";
+      hash = "sha256-q2zekWNn111lX8N938y8HjREvlNMtdCLJ4RveX9z8u8=";
+    })
   ];
 
   # We can't substitute the patch itself because substituteAll is itself a derivation,
