From: "sauricat" <sauricat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pebl: init at 2.3.0
Date: Sun, 01 Mar 2026 06:33:32 +0000
Message-ID: <495398.rc2868519055@nixpkgs.nixlore.dev>
In-Reply-To: <495398.rc2868429114@nixpkgs.nixlore.dev>
References: <495398@nixpkgs.nixlore.dev> <495398.rc2868429114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495398#discussion_r2868519055
X-GitHub-Login: sauricat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pebl/package.nix b/pkgs/by-name/pe/pebl/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  SDL2_mixer,
> +  SDL2_net,
> +  SDL2_gfx,
> +  curl,
> +  libpng,
> +}:
> +
> +clangStdenv.mkDerivation rec {

If we change it to stdenv, and use gcc/g++ toolchain, we might also do the following patch,

```diff
diff --git a/Makefile b/Makefile
index 9e63589..9231c55 100644
--- a/Makefile
+++ b/Makefile
@@ -60,7 +60,7 @@ CLXX = clang++
 # Wrapper targets that set OBJ_DIR and call the real targets
 # Default target
 main:
-	$(MAKE) OBJ_DIR=obj-native CC=$(CL) CXX=$(CLXX) main-real
+	$(MAKE) OBJ_DIR=obj-native CC=$(GCC) CXX=$(GCXX) main-real
 
 em-opt:
 	$(MAKE) OBJ_DIR=obj-em CC=$(EMCC) CXX=$(EMCXX) em-opt-real
@@ -73,8 +73,8 @@ em-opt-real: CC=$(EMCC)
 em-opt-real: CXX=$(EMCXX)
 em-test-real: CC=$(EMCC)
 em-test-real: CXX=$(EMCXX)
-main-real: CC=$(CL)
-main-real: CXX=$(CLXX)
+main-real: CC=$(GCC)
+main-real: CXX=$(GCXX)
 
 
 ifdef USE_DEBUG
@@ -880,12 +880,12 @@ VALIDATOR_OBJ = $(patsubst %.cpp, %.o, $(VALIDATOR_SRC))
 
 # Wrapper target
 validator:
-	$(MAKE) OBJ_DIR=obj-validator CC=$(CL) CXX=$(CLXX) validator-real
+	$(MAKE) OBJ_DIR=obj-validator CC=$(GCC) CXX=$(GCXX) validator-real
 
 # Real build target - minimal dependencies for validation
 # HTTP disabled but stub functions allow Transfer.pbl (used by 50+ tests) to load for validation
-validator-real: CC=$(CL)
-validator-real: CXX=$(CLXX)
+validator-real: CC=$(GCC)
+validator-real: CXX=$(GCXX)
 validator-real: USE_HTTP = 0
 validator-real: USE_PORTS = 0
 validator-real: USE_MIXER = 0
```

Seems good. No error in building. However, if we do so, and run the test command 
```
pebl2 $(dirname $(which pebl2))/../pebl2/battery/affectgrid/affectgrid.pbl
```
in shell, we will get
```
fish: Job 1, 'pebl2 $(dirname $(which pebl2))…' terminated by signal SIGSEGV (Address boundary error)
```

Switching `-O3` to `-O2` would not resolve this problem.

Therefore, I prefer not to make these changes.
