From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btrfs-assistant: 2.3.1 -> 2.3.2
Date: Wed, 14 Oct 2026 19:19:50 +0000
Message-ID: <574110.patch.c53927b1a090@nixpkgs.nixlore.dev>
In-Reply-To: <574110@nixpkgs.nixlore.dev>
References: <574110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574110/commits/c53927b1a09068b0d92edbb384fe8ecd300c9e9b
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop the unprivileged CLI crash patch, which is included in 2.3.2.
---
 pkgs/by-name/bt/btrfs-assistant/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/bt/btrfs-assistant/package.nix b/pkgs/by-name/bt/btrfs-assistant/package.nix
index d30e76613ecd..82306e4dff3a 100644
--- a/pkgs/by-name/bt/btrfs-assistant/package.nix
+++ b/pkgs/by-name/bt/btrfs-assistant/package.nix
@@ -12,29 +12,19 @@
   util-linux,
   enableSnapper ? true,
   nix-update-script,
-  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "btrfs-assistant";
-  version = "2.3.1";
+  version = "2.3.2";
 
   src = fetchFromGitLab {
     owner = "btrfs-assistant";
     repo = "btrfs-assistant";
     rev = finalAttrs.version;
-    hash = "sha256-sjqLmpiLdoV9wUxNqeBTzw4gkj5o0/guXzqp1uYhYnA=";
+    hash = "sha256-dug56EbUp2Bn84MFSDN3+EWPm+e9CZm//BFNqLA65xE=";
   };
 
-  patches = [
-    # Avoid unprivileged crashes before command-line arguments are processed.
-    # https://gitlab.com/btrfs-assistant/btrfs-assistant/-/merge_requests/98
-    (fetchpatch {
-      url = "https://gitlab.com/btrfs-assistant/btrfs-assistant/-/commit/5fb306c7871e5be63a8adf6fbce31c50fce7512b.diff";
-      hash = "sha256-JU9l611OoSOqKMI1cGRoFY9rnf1MC58DeMnI5vmAhKo=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     git
