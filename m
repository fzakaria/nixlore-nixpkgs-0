From: "Iulian Meghea" <iulian@plumelo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxc: fix CVE-2026-100395
Date: Wed, 11 Nov 2026 15:44:37 +0000
Message-ID: <586778.patch.11c82e5814cc@nixpkgs.nixlore.dev>
In-Reply-To: <586778@nixpkgs.nixlore.dev>
References: <586778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586778/commits/11c82e5814cc52027ad9b104ce7237b111eac77d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lxc-copy followed an attacker-controlled symlink when rewriting
/etc/hostname in a cloned rootfs, so a privileged clone of an
untrusted container could truncate and overwrite an arbitrary host
file. Backport the two upstream fixes until a release carries them.

(cherry picked from commit 2797f83cbe1fbf3015c8e644cfadb1ce5906a5c2)
---
 pkgs/by-name/lx/lxc/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/lx/lxc/package.nix b/pkgs/by-name/lx/lxc/package.nix
index 6577b065872a..b1dc7fa92dd1 100644
--- a/pkgs/by-name/lx/lxc/package.nix
+++ b/pkgs/by-name/lx/lxc/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
 
   bashInteractive,
   dbus,
@@ -57,6 +58,22 @@ stdenv.mkDerivation (finalAttrs: {
     # Fix hardcoded path of lxc-user-nic
     # This is needed to use unprivileged containers
     ./user-nic.diff
+
+    # CVE-2026-100395, GHSA-r23j-58gg-pjjc: lxc-copy followed symlinks while
+    # rewriting /etc/hostname in a cloned rootfs. Backported from git until a
+    # release containing the fix is available.
+    (fetchpatch {
+      name = "CVE-2026-100395-1-hostname-open.patch";
+      url = "https://github.com/lxc/lxc/commit/6424a91a55efc54edc25ca46e9165bd9f35b50b7.patch";
+      hash = "sha256-trkFDYxKO4g/7KH4PEwvjDS2+aKja4MXI5xrfXbWFT4=";
+    })
+
+    # follow-up to the same fix: keep fopen()'s truncation behavior
+    (fetchpatch {
+      name = "CVE-2026-100395-2-hostname-truncate.patch";
+      url = "https://github.com/lxc/lxc/commit/fa12709a79c2b63b3918297d7505108fcc840eb6.patch";
+      hash = "sha256-r0vEyUwG2NTiRzlVoSady2rro2S8wsF3AJnZEGIx7Ik=";
+    })
   ];
 
   mesonFlags = [
