From: "Honbra" <me@honbra.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_invidious:_2.20260626.0_=E2=86=92_2.20260723.0_Fixe?= =?utf-8?q?s_#544966_Removes_patch_for_CVE-2026-58447_(included_in_release?= =?utf-8?q?)?=
Date: Fri, 24 Jul 2026 21:57:49 +0000
Message-ID: <545414.patch.8c56925b18f4@nixpkgs.nixlore.dev>
In-Reply-To: <545414@nixpkgs.nixlore.dev>
References: <545414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545414/commits/8c56925b18f4be8864c54e2e1b5017918768bd65
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/iv-org/invidious/releases/tag/v2.20260723.0

(cherry picked from commit 388b7a4dd8b39e67d75d85ca1524d98b5c8ae5dc)
---
 pkgs/by-name/in/invidious/package.nix   | 10 ----------
 pkgs/by-name/in/invidious/versions.json |  8 ++++----
 2 files changed, 4 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/in/invidious/package.nix b/pkgs/by-name/in/invidious/package.nix
index 57d6250fee35..589f0e55d209 100644
--- a/pkgs/by-name/in/invidious/package.nix
+++ b/pkgs/by-name/in/invidious/package.nix
@@ -3,7 +3,6 @@
   callPackage,
   crystal,
   fetchFromGitHub,
-  fetchpatch2,
   librsvg,
   pkg-config,
   libxml2,
@@ -42,15 +41,6 @@ crystal.buildCrystalPackage rec {
     inherit (versions.invidious) hash;
   };
 
-  patches = [
-    # Remove with the first release containing this commit.
-    (fetchpatch2 {
-      name = "CVE-2026-58447.patch";
-      url = "https://github.com/iv-org/invidious/commit/77ad41678b45c4f6815940123f1796fc51259f45.patch?full_index=1";
-      hash = "sha256-0pf6eu0ckQ2gYHLr2tEDy+1dvAhVjepG26kuxuHbZl8=";
-    })
-  ];
-
   postPatch =
     let
       # Replacing by the value (templates) of the variables ensures that building
diff --git a/pkgs/by-name/in/invidious/versions.json b/pkgs/by-name/in/invidious/versions.json
index 74b6e3663d93..bb9e89200c4c 100644
--- a/pkgs/by-name/in/invidious/versions.json
+++ b/pkgs/by-name/in/invidious/versions.json
@@ -1,9 +1,9 @@
 {
   "invidious": {
-    "hash": "sha256-xJZjEnSeMnDo37ohtSAI2ucaPPv+nBYdrslHUCL/Pd8=",
-    "version": "2.20260626.0",
-    "date": "2026.06.27",
-    "commit": "ad0bd928"
+    "hash": "sha256-QV3fN0wwbtds5hoQfPu56rlULe2/xu0Kw9wAS9fszKQ=",
+    "version": "2.20260723.0",
+    "date": "2026.07.23",
+    "commit": "5953859e"
   },
   "videojs": {
     "hash": "sha256-jED3zsDkPN8i6GhBBJwnsHujbuwlHdsVpVqa1/pzSH4="
