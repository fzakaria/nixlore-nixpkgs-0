From: "rkjnsn" <rkjnsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: Make llvm_21, etc honor llvmPackages overrides
Date: Fri, 22 May 2026 08:22:18 +0000
Message-ID: <515346.c4516923963@nixpkgs.nixlore.dev>
In-Reply-To: <515346@nixpkgs.nixlore.dev>
References: <515346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515346#issuecomment-4516923963
X-GitHub-Login: rkjnsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
--- before.txt	2026-04-29 18:12:13.999287724 -0700
+++ after.txt	2026-05-21 22:50:19.162755728 -0700
@@ -2,34 +2,34 @@
 nix-repl> pkgs1 = import ./. {};
 Added pkgs1.
 
 nix-repl> pkgs2 = import ./. { overlays = [(final: prev: {llvmPackages_21 = prev.llvmPackages_21.overrideScope (lfinal: lprev: {libllvm = lprev.libllvm.overrideAttrs (old: {postPatch = (old.postPatch or "") + "\necho 'config.unsupported = True' > llvm/test/tools/llvm-exegesis/X86/latency/lit.local.cfg";});});})]; };
 Added pkgs2.
 
 nix-repl> pkgs1.llvm
 «derivation /nix/store/yzdp3c67cizabb892j98fi4x48q5n1f6-llvm-21.1.8.drv»
 
 nix-repl> pkgs1.libllvm
 «derivation /nix/store/yzdp3c67cizabb892j98fi4x48q5n1f6-llvm-21.1.8.drv»
 
 nix-repl> pkgs1.clang
 «derivation /nix/store/kvn093kyk728g66mwfswwvv8d3832wvn-clang-wrapper-21.1.8.drv»
 
 nix-repl> pkgs1.llvm_21
 «derivation /nix/store/yzdp3c67cizabb892j98fi4x48q5n1f6-llvm-21.1.8.drv»
 
 nix-repl> pkgs1.clang_21
 «derivation /nix/store/kvn093kyk728g66mwfswwvv8d3832wvn-clang-wrapper-21.1.8.drv»
 
 nix-repl> pkgs2.llvm
 «derivation /nix/store/6b2r5fyg1k5i8w8vzz9i7cshl4ab89kb-llvm-21.1.8.drv»
 
 nix-repl> pkgs2.libllvm
 «derivation /nix/store/6b2r5fyg1k5i8w8vzz9i7cshl4ab89kb-llvm-21.1.8.drv»
 
 nix-repl> pkgs2.clang
 «derivation /nix/store/6k7v34j5wqgf7apb6f7jnni0fvsg3yn8-clang-wrapper-21.1.8.drv»
 
 nix-repl> pkgs2.llvm_21
-«derivation /nix/store/yzdp3c67cizabb892j98fi4x48q5n1f6-llvm-21.1.8.drv»
+«derivation /nix/store/6b2r5fyg1k5i8w8vzz9i7cshl4ab89kb-llvm-21.1.8.drv»
 
 nix-repl> pkgs2.clang_21
-«derivation /nix/store/kvn093kyk728g66mwfswwvv8d3832wvn-clang-wrapper-21.1.8.drv»
+«derivation /nix/store/6k7v34j5wqgf7apb6f7jnni0fvsg3yn8-clang-wrapper-21.1.8.drv»
```
