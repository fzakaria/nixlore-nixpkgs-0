From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] linux: drop obsolete hardened variant patching
Date: Wed, 07 Oct 2026 01:38:24 +0000
Message-ID: <571141.patch.7c34df332248@nixpkgs.nixlore.dev>
In-Reply-To: <571141@nixpkgs.nixlore.dev>
References: <571141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571141/commits/7c34df332248f979b0331b9967db93c8ab21b57b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hardened kernel was removed, but this is in any case redundant
to the blanket `patchShebangs scripts` a few lines below.
---
 pkgs/os-specific/linux/kernel/build.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index dd49ad44673a..42a7dcacae86 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -293,9 +293,6 @@ lib.makeOverridable (
     ++ commonMakeFlags;
 
     postPatch = ''
-      # Some linux-hardened patches now remove certain files in the scripts directory, so the file may not exist.
-      [[ -f scripts/ld-version.sh ]] && patchShebangs scripts/ld-version.sh
-
       # Set randstruct seed to a deterministic but diversified value. Note:
       # we could have instead patched gen-random-seed.sh to take input from
       # the buildFlags, but that would require also patching the kernel's
