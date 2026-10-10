From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: fix reproducibility of repart VFAT images
Date: Sat, 10 Oct 2026 22:08:45 +0000
Message-ID: <572619.patch.609d6558c470@nixpkgs.nixlore.dev>
In-Reply-To: <572619@nixpkgs.nixlore.dev>
References: <572619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572619/commits/609d6558c47013c14b47d379d00d466d61495b28
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (OpenAI gpt-6.1-sol)
---
 pkgs/os-specific/linux/systemd/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 958c424ba30e..c152795cbafe 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -5,6 +5,7 @@
   pkgsCross,
   testers,
   fetchFromGitHub,
+  fetchpatch,
   buildPackages,
   makeBinaryWrapper,
   ninja,
@@ -242,6 +243,18 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isGnu) [
     ./0006-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch
+  ]
+  ++ [
+    # Reproducible recursive copying and VFAT population by systemd-repart.
+    (fetchpatch {
+      name = "systemd-repart-vfat-reproducible.patch";
+      url = "https://github.com/systemd/systemd/commit/d5d3fbce100bbbf33f1334c861643428be2b3461.patch?full_index=1";
+      hash = "sha256-GQ+cXnBoC0Mqw8edW6nF2EbQBjjtuO3vN8BKQlzIaJ4=";
+      includes = [
+        "src/shared/copy.c"
+        "src/shared/mkfs-util.c"
+      ];
+    })
   ];
 
   postPatch = ''
