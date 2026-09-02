From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gccNGPackages_16: Init
Date: Wed, 02 Sep 2026 05:30:07 +0000
Message-ID: <557254.rc3911020801@nixpkgs.nixlore.dev>
In-Reply-To: <557254.patch.0fdf5b63f94a@nixpkgs.nixlore.dev>
References: <557254@nixpkgs.nixlore.dev> <557254.patch.0fdf5b63f94a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557254#discussion_r3911020801
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/ng/common/libatomic/default.nix b/pkgs/development/compilers/gcc/ng/common/libatomic/default.nix
> @@ -43,18 +43,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -        "libatomic/configure.ac"
> -      ];
> -    })
> -    (getVersionFile "libatomic/gthr-include.patch")
> -  ];
> +  patches =
> +    lib.optionals (lib.versionAtLeast release_version "16") [
> +      (getVersionFile "libatomic/no-gcc-objdir-install.patch")

Need to also map these patches in `common/patches.nix`, otherwise when `gitRelease` builds look for them under `ng/git`, they only exist under `ng/16`

```diff
--- a/pkgs/development/compilers/gcc/ng/common/patches.nix
+++ b/pkgs/development/compilers/gcc/ng/common/patches.nix
@@
 {
+  "libatomic/no-gcc-objdir-install.patch" = [
+    {
+      after = "16";
+      path = ../16;
+    }
+  ];
+  "libgomp/uid-buffer-size.patch" = [
+    {
+      after = "16";
+      path = ../16;
+    }
+  ];
```
