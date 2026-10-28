From: "qqvoil" <voilthuman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprshot: fix clipboard wipe and notification on cancelled selection
Date: Wed, 28 Oct 2026 20:19:38 +0000
Message-ID: <580220.patch.53088e527df6@nixpkgs.nixlore.dev>
In-Reply-To: <580220@nixpkgs.nixlore.dev>
References: <580220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580220/commits/53088e527df642b19097b06d6cf68f1d0f8413a0
X-GitHub-Login: qqvoil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When selection is cancelled via Escape in slurp, geometry is empty. Previously, save_geometry would still execute, piping empty output to wl-copy which cleared the clipboard, and triggering a false 'Screenshot saved' notification.

Upstream PR: https://github.com/Gustash/Hyprshot/pull/156
Fixes: https://github.com/Gustash/Hyprshot/issues/79
---
 pkgs/by-name/hy/hyprshot/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/hy/hyprshot/package.nix b/pkgs/by-name/hy/hyprshot/package.nix
index 67f4bc885b77..8116ad520b8a 100644
--- a/pkgs/by-name/hy/hyprshot/package.nix
+++ b/pkgs/by-name/hy/hyprshot/package.nix
@@ -2,6 +2,7 @@
   stdenvNoCC,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   hyprland,
   jq,
   grim,
@@ -24,6 +25,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-9taTmV357cWglMGuN3NLq3bfNneFthwV6y+Ml4qEeHA=";
   };
 
+  patches = [
+    # Fix clipboard wipe and false notification on cancelled selection
+    # https://github.com/Gustash/Hyprshot/pull/156
+    (fetchpatch {
+      name = "fix-cancel-clipboard-wipe.patch";
+      url = "https://github.com/Gustash/Hyprshot/commit/ceefa2ae488656548574a94bb4562e0e126bf448.patch";
+      hash = "sha256-Za04FGqNMwu1X3P2Hzid5arkH3iEWddhVuUNn4sVfQ4=";
+    })
+  ];
+
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
