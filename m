From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl.pkgs.Test2Harness: doCheck = false when building native musl/llvm
Date: Sat, 18 Oct 2025 12:58:18 +0000
Message-ID: <451665.rc2442413858@nixpkgs.nixlore.dev>
In-Reply-To: <451665.rc2441735240@nixpkgs.nixlore.dev>
References: <451665@nixpkgs.nixlore.dev> <451665.rc2441735240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451665#discussion_r2442413858
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -33309,7 +33309,9 @@ with self;
>  
>      # The t/integration/preload.t test is broken on riscv64
>      # https://github.com/Test-More/Test2-Harness/issues/290
> -    doCheck = !stdenv.hostPlatform.isRiscV;
> +    # checks on native musl/llvm also fail
> +    doCheck =
> +      !stdenv.hostPlatform.isRiscV && (stdenv.hostPlatform.useLLVM && !stdenv.hostPlatform.isGnu);

@vcunat apparently not according to nixpkgs-review

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451665 --package pkgsMusl.perl540Packages.Test2Harness --package pkgs.perl540Packages.Test2Harness --package pkgsMusl.pkgsLLVM.perl540Packages.Test2Harness --package pkgsLLVM.perl540Packages.Test2Harness`
Commit: `91e5fadb16be26eae3c41c6a6e38b686b96d3a4c`

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- pkgs.perl540Packages.Test2Harness
- pkgs.perl540Packages.Test2Harness.devdoc (pkgs.perl540Packages.Test2Harness.devdoc.devdoc)
- pkgsLLVM.perl540Packages.Test2Harness
- pkgsLLVM.perl540Packages.Test2Harness.devdoc (pkgsLLVM.perl540Packages.Test2Harness.devdoc.devdoc)
- pkgsMusl.perl540Packages.Test2Harness
- pkgsMusl.perl540Packages.Test2Harness.devdoc (pkgsMusl.perl540Packages.Test2Harness.devdoc.devdoc)
- pkgsMusl.pkgsLLVM.perl540Packages.Test2Harness
- pkgsMusl.pkgsLLVM.perl540Packages.Test2Harness.devdoc (pkgsMusl.pkgsLLVM.perl540Packages.Test2Harness.devdoc.devdoc)
