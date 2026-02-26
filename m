From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_opencilk: init at 19.1.7 (OpenCilk v3.0)
Date: Thu, 26 Feb 2026 02:57:08 +0000
Message-ID: <494221.rc2856620504@nixpkgs.nixlore.dev>
In-Reply-To: <494221.patch.d85a2a88ef17@nixpkgs.nixlore.dev>
References: <494221@nixpkgs.nixlore.dev> <494221.patch.d85a2a88ef17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494221#discussion_r2856620504
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
> @@ -32,6 +32,14 @@ let
>        rev-version = "23.0.0-unstable-2026-02-23";
>        sha256 = "sha256-0ap9AFwouOuhVqeRzLaS7mYkBBCGFIakNbgv/VVrRns=";
>      };
> +    "opencilk" = {
> +      monorepoSrc = callPackage ./common/opencilk-source.nix { };
> +      officialRelease.version = "19.1.7";
> +      officialRelease.sha256 = null;

`officialRelease.sha256 = null;` is an invalid hash value if the code path ever falls back to fetching the monorepo via `fetchFromGitHub` (e.g. if someone overrides `monorepoSrc = null` when calling `mkLLVMPackages`). Since this OpenCilk package set is still modeled as an `officialRelease`, it would be safer to set this to the real 19.1.7 sha256 (same as upstream LLVM 19.1.7) or restructure the metadata so `officialRelease` doesn’t carry an unusable sha256.
```suggestion
      officialRelease.sha256 = "sha256-cZAB5vZjeTsXt9QHbP5xluWNQnAHByHtHnAhVDV0E6I=";
```
