From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vboot_reference: fix hardcoded FHS path for futility
Date: Sat, 26 Jul 2025 19:55:17 +0000
Message-ID: <428680.patch.7de9c5e2f4d6@nixpkgs.nixlore.dev>
In-Reply-To: <428680@nixpkgs.nixlore.dev>
References: <428680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428680/commits/7de9c5e2f4d6cd86113562a1acc2b620d8f5de51
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vb/vboot_reference/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vb/vboot_reference/package.nix b/pkgs/by-name/vb/vboot_reference/package.nix
index 3c9ffbf9a881..4abcae9ca7b8 100644
--- a/pkgs/by-name/vb/vboot_reference/package.nix
+++ b/pkgs/by-name/vb/vboot_reference/package.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation {
     substituteInPlace Makefile \
       --replace-fail "-Wno-unknown-warning" ""
 
+    substituteInPlace futility/misc.c --replace-fail "/bin/cp" "cp"
+
     patchShebangs scripts
   '';
 
