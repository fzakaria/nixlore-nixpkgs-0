From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] logseq-og: 0.10.15 -> 1.0.0, change to actual OG branch
Date: Wed, 18 Nov 2026 17:12:47 +0000
Message-ID: <590003.patch.50ab5c718fcf@nixpkgs.nixlore.dev>
In-Reply-To: <590003@nixpkgs.nixlore.dev>
References: <590003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590003/commits/50ab5c718fcfa0c0672974de3fec163a77d659ae
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lo/logseq-og/electron-forge-disable-signing.patch      | 2 +-
 pkgs/by-name/lo/logseq-og/package.nix                      | 7 ++++---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lo/logseq-og/electron-forge-disable-signing.patch b/pkgs/by-name/lo/logseq-og/electron-forge-disable-signing.patch
index 8f4d118c93d7..29dfb5fe0c9b 100644
--- a/pkgs/by-name/lo/logseq-og/electron-forge-disable-signing.patch
+++ b/pkgs/by-name/lo/logseq-og/electron-forge-disable-signing.patch
@@ -7,7 +7,7 @@ index 5a349a2..f967102 100644
        }
      ],
 -    osxSign: {
--      identity: 'Developer ID Application: Tiansheng Qin',
+-      identity: 'Developer ID Application: Logseq Inc. (K378MFWK59)',
 -      'hardened-runtime': true,
 -      entitlements: 'entitlements.plist',
 -      'entitlements-inherit': 'entitlements.plist',
diff --git a/pkgs/by-name/lo/logseq-og/package.nix b/pkgs/by-name/lo/logseq-og/package.nix
index 9eff3bf535ee..9b674214e3b8 100644
--- a/pkgs/by-name/lo/logseq-og/package.nix
+++ b/pkgs/by-name/lo/logseq-og/package.nix
@@ -30,13 +30,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "logseq";
-  version = "0.10.15";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "logseq";
-    repo = "logseq";
+    repo = "og";
     tag = finalAttrs.version;
-    hash = "sha256-knosNA2Gqy10Kr9HWnBdYNlV51zzgFuL8cdioVlAk0Q=";
+    hash = "sha256-4IvtEmgELTxc0AyzGK3xomYP//wAnwP4vtsJkZ36WbI=";
   };
 
   patches = [
@@ -136,6 +136,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   nativeBuildInputs =
     let
