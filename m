From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] linux: move `KBUILD_BUILD_TIMESTAMP` to `makeFlags`
Date: Wed, 07 Oct 2026 01:38:31 +0000
Message-ID: <571141.patch.d0b560c0d1a2@nixpkgs.nixlore.dev>
In-Reply-To: <571141@nixpkgs.nixlore.dev>
References: <571141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571141/commits/d0b560c0d1a2d05bf1790d2044a77a5cd274ea0d
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per [the documentation]:

> The value has to be a string that can be passed to date -d.

So we don’t need to run this through `date(1)` ourselves.

[the documentation]:
<https://docs.kernel.org/kbuild/kbuild.html#kbuild-build-timestamp>
---
 pkgs/os-specific/linux/kernel/build.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 984000cefb40..41d5441c48c7 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -324,6 +324,7 @@ lib.makeOverridable (
 
     makeFlags = [
       "O=$(buildRoot)"
+      "KBUILD_BUILD_TIMESTAMP=@$(SOURCE_DATE_EPOCH)"
 
       "DTC_FLAGS=-@"
 
@@ -396,8 +397,6 @@ lib.makeOverridable (
         exit 1
       fi
 
-      buildFlags+=("KBUILD_BUILD_TIMESTAMP=$(date -u -d @$SOURCE_DATE_EPOCH)")
-
       cd $buildRoot
     '';
 
