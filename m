From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/34] systemd: lib.flatten map -> lib.concatMap
Date: Sun, 26 Oct 2025 11:13:13 +0000
Message-ID: <455788.patch.b03fd3658e4c@nixpkgs.nixlore.dev>
In-Reply-To: <455788@nixpkgs.nixlore.dev>
References: <455788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455788/commits/b03fd3658e4c8701aeda3cbf1d05b30a4a72ca0c
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 964ebdf07d2b..4c443cf28479 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -754,7 +754,7 @@ stdenv.mkDerivation (finalAttrs: {
       mesonFlagsArray+=(-Dntp-servers="0.nixos.pool.ntp.org 1.nixos.pool.ntp.org 2.nixos.pool.ntp.org 3.nixos.pool.ntp.org")
       export LC_ALL="en_US.UTF-8";
 
-      ${lib.concatStringsSep "\n" (lib.flatten (map mkSubstitute binaryReplacements))}
+      ${lib.concatStringsSep "\n" (lib.concatMap mkSubstitute binaryReplacements)}
       ${lib.concatMapStringsSep "\n" mkEnsureSubstituted binaryReplacements}
 
       substituteInPlace src/libsystemd/sd-journal/catalog.c \
