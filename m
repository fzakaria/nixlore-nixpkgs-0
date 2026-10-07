From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] linux: drop obsolete Makefile path replacement
Date: Wed, 07 Oct 2026 01:38:23 +0000
Message-ID: <571141.patch.5bdfc097b1ac@nixpkgs.nixlore.dev>
In-Reply-To: <571141@nixpkgs.nixlore.dev>
References: <571141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571141/commits/5bdfc097b1ac1123035669399ca02c7c31778b52
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed upstream in 5.11 with [436e980e2ed526832de822cbf13c317a458b78e1],
backported to 5.10 with [3ca425885bb74e8b286308707c067aaabc6f4fce],
and moved out of the Makefile entirely in 6.6 with
[79b96c332241c06b4c63cfa0e23a539558b79b90].

[436e980e2ed526832de822cbf13c317a458b78e1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=436e980e2ed526832de822cbf13c317a458b78e1>

[3ca425885bb74e8b286308707c067aaabc6f4fce]:
<https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=3ca425885bb74e8b286308707c067aaabc6f4fce>

[79b96c332241c06b4c63cfa0e23a539558b79b90]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=79b96c332241c06b4c63cfa0e23a539558b79b90>
---
 pkgs/os-specific/linux/kernel/build.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 2167ff2c6b40..dd49ad44673a 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -293,9 +293,6 @@ lib.makeOverridable (
     ++ commonMakeFlags;
 
     postPatch = ''
-      # Ensure that depmod gets resolved through PATH
-      sed -i Makefile -e 's|= /sbin/depmod|= depmod|'
-
       # Some linux-hardened patches now remove certain files in the scripts directory, so the file may not exist.
       [[ -f scripts/ld-version.sh ]] && patchShebangs scripts/ld-version.sh
 
