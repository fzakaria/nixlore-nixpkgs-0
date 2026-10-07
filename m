From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] linux: move `KBUILD_BUILD_VERSION` to `makeFlags`
Date: Wed, 07 Oct 2026 01:38:32 +0000
Message-ID: <571141.patch.1d4847e80275@nixpkgs.nixlore.dev>
In-Reply-To: <571141@nixpkgs.nixlore.dev>
References: <571141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571141/commits/1d4847e8027583cdcfff3e55657025cb2891520f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No reason for this to be inconsistent between invocations, and it
keeps flags out of our build targets variable.
---
 pkgs/os-specific/linux/kernel/build.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 41d5441c48c7..f7727dc39554 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -218,7 +218,6 @@ lib.makeOverridable (
           });
 
     buildFlags = [
-      "KBUILD_BUILD_VERSION=1-NixOS"
       target
       "scripts_gdb"
     ]
@@ -325,6 +324,7 @@ lib.makeOverridable (
     makeFlags = [
       "O=$(buildRoot)"
       "KBUILD_BUILD_TIMESTAMP=@$(SOURCE_DATE_EPOCH)"
+      "KBUILD_BUILD_VERSION=1-NixOS"
 
       "DTC_FLAGS=-@"
 
