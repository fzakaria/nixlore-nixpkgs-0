From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openblas (cross compiled to aarch64 from x86_64)
Date: Sat, 16 May 2026 17:17:26 +0000
Message-ID: <514098.c4467573978@nixpkgs.nixlore.dev>
In-Reply-To: <514098@nixpkgs.nixlore.dev>
References: <514098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514098#issuecomment-4467573978
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick workaround:

```patch
diff --git pkgs/development/libraries/science/math/openblas/default.nix pkgs/development/libraries/science/math/openblas/default.nix
index 6274578cfcdf..b7868e207f51 100644
--- pkgs/development/libraries/science/math/openblas/default.nix
+++ pkgs/development/libraries/science/math/openblas/default.nix
@@ -76,7 +76,7 @@ let
     aarch64-linux = {
       BINARY = 64;
       TARGET = setTarget "ARMV8";
-      DYNAMIC_ARCH = setDynamicArch true;
+      DYNAMIC_ARCH = setDynamicArch false;
       USE_OPENMP = true;
     };
```
