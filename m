From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.aotriton: 0.11.1b -> 0.12b (fix rocm torch builds)
Date: Sun, 20 Sep 2026 04:28:30 +0000
Message-ID: <562330.rc4056117249@nixpkgs.nixlore.dev>
In-Reply-To: <562330.rc3991256651@nixpkgs.nixlore.dev>
References: <562330@nixpkgs.nixlore.dev> <562330.rc3991256651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562330#discussion_r4056117249
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/aotriton/default.nix b/pkgs/development/rocm-modules/aotriton/default.nix
> @@ -37,13 +37,13 @@ let
> [...]
>      owner = "ROCm";
>      repo = "aotriton";
>      tag = finalAttrs.version;
> -    hash = "sha256-F7JjyS+6gMdCpOFLldTsNJdVzzVwd6lwW7+V8ZOZfig=";
> +    hash = "sha256-zH4hsUczFpaok3CXCjhgFt7kDmvfPRHUBf2kpUegeOc=";
>      leaveDotGit = true;
>      # fetch all submodules except unused triton submodule that is ~500MB
>      postFetch = ''

Upstream seems to have picked this 'manual checkout via cmake' pattern for future dependencies. https://github.com/ROCm/aotriton/tree/0.14b/third_party. Looking at the current postFetch more closely: it can be removed as there are no other submodules in use.

Diff is roughly:
```diff
diff --git a/pkgs/development/rocm-modules/aotriton/default.nix b/pkgs/development/rocm-modules/aotriton/default.nix
index f0238dacde2c..518a5aad7fe4 100644
--- a/pkgs/development/rocm-modules/aotriton/default.nix
+++ b/pkgs/development/rocm-modules/aotriton/default.nix
@@ -43,25 +43,20 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "aotriton";
     tag = finalAttrs.version;
-    hash = "sha256-zH4hsUczFpaok3CXCjhgFt7kDmvfPRHUBf2kpUegeOc=";
+    hash = "sha256-HVahdCVvLRqwLIZy2sCCvYCXOav6lqoXCs5bmVLr49E=";
     leaveDotGit = true;
-    # fetch all submodules except unused triton submodule that is ~500MB
-    postFetch = ''
-      cd $out
-      git reset --hard HEAD
-      for submodule in $(git config --file .gitmodules --get-regexp path | awk '{print $2}' | grep '^third_party/' | grep -v '^third_party/triton$'); do
-        git submodule update --init --recursive "$submodule"
-      done
-      cd third_party
-      git clone --depth 1 --branch "v0.1.11" -c advice.detachedHead=false https://github.com/ROCm/aiter.git
-      find "$out" -name .git -print0 | xargs -0 rm -rf
-    '';
+    # for reference false is the default, setting it here to document upstream has an unused triton submodule that is ~500MB we don't want to download.
+    fetchSubmodules = false;
   };

   patches = [
     ./aiter-no-git-checkout.patch
   ];

+  postPatch = ''
+      ln -s ${python3.pkgs.amd-aiter.src} third_party/aiter
+  '';
+
   cmakeBuildType = "RelWithDebInfo";
   separateDebugInfo = true;
   __structuredAttrs = true;
```
