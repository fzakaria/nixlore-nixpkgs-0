From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] lxc: 6.0.4 -> 6.0.5
Date: Wed, 20 Aug 2025 22:09:56 +0000
Message-ID: <435415.patch.7f82e7f20b95@nixpkgs.nixlore.dev>
In-Reply-To: <435415@nixpkgs.nixlore.dev>
References: <435415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435415/commits/7f82e7f20b954cfd7630b7d3073e4e4f89bab5c9
X-GitHub-Login: micash545
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://discuss.linuxcontainers.org/t/lxc-6-0-5-lts-has-been-released/24438

Diff: https://github.com/lxc/lxc/compare/v6.0.4...v6.0.5
(cherry picked from commit db7c9dc0e02d9305dee435542b6377fc1f1c6c2a)
---
 pkgs/by-name/lx/lxc/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/lx/lxc/package.nix b/pkgs/by-name/lx/lxc/package.nix
index 14b13e73527d..12507f26ed99 100644
--- a/pkgs/by-name/lx/lxc/package.nix
+++ b/pkgs/by-name/lx/lxc/package.nix
@@ -17,19 +17,18 @@
   pkg-config,
   systemd,
 
-  fetchpatch,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lxc";
-  version = "6.0.4";
+  version = "6.0.5";
 
   src = fetchFromGitHub {
     owner = "lxc";
     repo = "lxc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zmL568PprrpIWTVCkScXHEzTZ+NduSH4r8ETnz4NY64=";
+    hash = "sha256-bnvKSs7w1cq3vP2BzX4kfDrGUIFhU4Fnu5pM81jPVQ8=";
   };
 
   nativeBuildInputs = [
@@ -58,13 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Fix hardcoded path of lxc-user-nic
     # This is needed to use unprivileged containers
     ./user-nic.diff
-
-    # Fixes https://github.com/zabbly/incus/issues/81
-    (fetchpatch {
-      name = "4536.patch";
-      url = "https://patch-diff.githubusercontent.com/raw/lxc/lxc/pull/4536.patch";
-      hash = "sha256-yEqK9deO2MhfPROPfBw44Z752Mc5bR8DBKl1KrGC+5c=";
-    })
   ];
 
   mesonFlags = [
