From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.llvm.llvm (staging-next)
Date: Thu, 24 Sep 2026 11:37:03 +0000
Message-ID: <565696.c5813318989@nixpkgs.nixlore.dev>
In-Reply-To: <565696@nixpkgs.nixlore.dev>
References: <565696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565696#issuecomment-5813318989
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Short term this patch resolves the issue:

```diff
diff --git a/pkgs/development/rocm-modules/llvm/default.nix b/pkgs/development/rocm-modules/llvm/default.nix
index 1ff69dea9692..983de75a35ea 100644
--- a/pkgs/development/rocm-modules/llvm/default.nix
+++ b/pkgs/development/rocm-modules/llvm/default.nix
@@ -314,7 +314,8 @@ overrideLlvmPackagesRocm (s: {
         hash = "sha256-6Pj3pRESaho60YhXWwaQxEKteSuziZseeT4FbZqZANk=";
       })
     ]
-    ++ old.patches
+    # patch appears to require llvm > 22.0.0, introduced in https://github.com/NixOS/nixpkgs/pull/564039 against llvm 22.1.8
+    ++ (lib.filter (p: !(lib.hasSuffix "backport-minimal-arm64e_x1-support.patch" (baseNameOf (toString p)))) old.patches)
     ++ [
       ./perf-increase-namestring-size.patch
       # v64i8 shuffle lowering inf loop on VBMI targets, hangs whisper-cpp etc
```
