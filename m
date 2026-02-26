From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_opencilk: init at 19.1.7 (OpenCilk v3.0)
Date: Thu, 26 Feb 2026 02:57:07 +0000
Message-ID: <494221.rc2856620486@nixpkgs.nixlore.dev>
In-Reply-To: <494221.patch.d85a2a88ef17@nixpkgs.nixlore.dev>
References: <494221@nixpkgs.nixlore.dev> <494221.patch.d85a2a88ef17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494221#discussion_r2856620486
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/opencilk-source.nix b/pkgs/development/compilers/llvm/common/opencilk-source.nix
> @@ -0,0 +1,39 @@
> [...]
> +    owner = "OpenCilk";
> +    repo = "productivity-tools";
> +    rev = "opencilk/${version}";
> +    hash = "sha256-E59xva3+TFo7VCUO7/qVgHr0ZSiZq1cByRzCVfrQlP8=";
> +  };
> +
> +in
> +runCommand "opencilk-source-${version}" { } ''

`llvmPackages_opencilk`’s `monorepoSrc` is produced by `runCommand` without a `passthru` attribute. Several existing LLVM sub-derivations still do `runCommand ... { inherit (monorepoSrc) passthru; } ...` (e.g. bolt/lld/mlir/openmp), which will raise an evaluation error as soon as those attributes are accessed in the OpenCilk package set.

Consider adding a `passthru` attr to this `runCommand` result (e.g. describing the assembled sources/revs), or alternatively update all remaining consumers to guard `passthru` with `(monorepoSrc ? passthru)` like was done for clang/compiler-rt/llvm in this PR.
```suggestion
runCommand "opencilk-source-${version}" {
  passthru = {
    inherit version opencilkProject cheetah productivityTools;
  };
} ''
```
