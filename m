From: "Atilili" <155106095+Atilil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aquamarine: backport DisplayLink/evdi hotplug fix
Date: Mon, 19 Oct 2026 20:07:09 +0000
Message-ID: <576098.patch.1d082421342a@nixpkgs.nixlore.dev>
In-Reply-To: <576098@nixpkgs.nixlore.dev>
References: <576098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576098/commits/1d082421342a133e83fbd8124c3aa590e2ed9e93
X-GitHub-Login: Atilil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a patch to fix DisplayLink/evdi hotplug issue.

Not-cherry-picked-because: master already ships aquamarine >= 0.12, which includes this fix
---
 pkgs/by-name/aq/aquamarine/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/aq/aquamarine/package.nix b/pkgs/by-name/aq/aquamarine/package.nix
index 9c81d0c2fcd8..c0559600bb3f 100644
--- a/pkgs/by-name/aq/aquamarine/package.nix
+++ b/pkgs/by-name/aq/aquamarine/package.nix
@@ -3,6 +3,7 @@
   gcc15Stdenv,
   cmake,
   fetchFromGitHub,
+  fetchpatch,
   hwdata,
   hyprutils,
   hyprwayland-scanner,
@@ -32,6 +33,14 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-nGiqEpbQK/tg7Mzyb8kIik9uDcm3cInWDcHRquFAOS4=";
   };
 
+  patches = [
+    # Fixes DisplayLink/evdi hotplug, https://github.com/hyprwm/aquamarine/issues/311
+    (fetchpatch {
+      url = "https://github.com/hyprwm/aquamarine/commit/ff9b933d5559ca88289f8d2521dda39640b5aaab.patch";
+      hash = "sha256-laJPtdNoosRpvAkpl8Lv7Zh/cF0eap4lSAZKiAKdKWI=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     hyprwayland-scanner
