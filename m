From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mutter: apply patch to fix HDR with 50.4
Date: Mon, 17 Aug 2026 07:01:59 +0000
Message-ID: <553545.patch.1cb1f30576a7@nixpkgs.nixlore.dev>
In-Reply-To: <553545@nixpkgs.nixlore.dev>
References: <553545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553545/commits/1cb1f30576a73a25912f5fe23160e4f5d3c3c14a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0638e1cb05cfc95a37371d45ca5f53381ae4eef3)
---
 pkgs/by-name/mu/mutter/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
index 552c84d5fcfe..3681cb526685 100644
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -1,5 +1,6 @@
 {
   fetchurl,
+  fetchpatch,
   runCommand,
   lib,
   stdenv,
@@ -183,6 +184,17 @@ stdenv.mkDerivation (finalAttrs: {
     ]))
   ];
 
+  patches = [
+    # Fix HDR corruption by reverting this commit. See:
+    # - https://gitlab.gnome.org/GNOME/mutter/-/work_items/4952
+    # - https://gitlab.gnome.org/GNOME/mutter/-/work_items/4967
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/mutter/-/commit/a1ae71798ef1ab2e0d2f753f5c98b38b1039b056.patch";
+      hash = "sha256-J2eKhM3YEFEVmcpMq2SxSOsPeEWrJTv+UcBDO+gRC4M=";
+      revert = true;
+    })
+  ];
+
   postPatch = ''
     patchShebangs src/backends/native/gen-default-modes.py
 
