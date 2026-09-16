From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: fix updatectl <-> systemd-updated communication
Date: Wed, 16 Sep 2026 13:25:49 +0000
Message-ID: <563894.patch.1c2970c1926d@nixpkgs.nixlore.dev>
In-Reply-To: <563894@nixpkgs.nixlore.dev>
References: <563894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563894/commits/1c2970c1926d8fb76e0bfa090492e98a7f7ddfa1
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updatectl currently fails to hear back from systemd-updated after an
update and assumes that no further action is to be taken. This means
in practice that `updatectl update --reboot` doesn't reboot after an
update.

Not-cherry-picked-because: Unstable is already on v261 with the fix
---
 pkgs/os-specific/linux/systemd/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 3bc724c8338d..c5634c5d31a5 100644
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
@@ -237,6 +238,15 @@ stdenv.mkDerivation (finalAttrs: {
     ./0003-add-rootprefix-to-lookup-dir-paths.patch
     ./0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
     ./0005-core-don-t-taint-on-unmerged-usr.patch
+
+    (fetchpatch {
+      url = "https://github.com/systemd/systemd/commit/db3bfa0c4cd7f5246ca73d399c8f9e2e337bd313.patch";
+      hash = "sha256-EXg0JV6G4nLc2IrpslooSGzZ9x4dHB+ruX6QsWksUYI=";
+
+      excludes = [
+        "test/units/TEST-72-SYSUPDATE.sh"
+      ];
+    })
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isGnu) [
     ./0006-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch
