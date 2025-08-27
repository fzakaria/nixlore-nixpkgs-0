From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima, lima-additional-guestagents: share source
Date: Wed, 27 Aug 2025 09:23:02 +0000
Message-ID: <437460.rc2303380896@nixpkgs.nixlore.dev>
In-Reply-To: <437460.patch.900ebdb9e482@nixpkgs.nixlore.dev>
References: <437460@nixpkgs.nixlore.dev> <437460.patch.900ebdb9e482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437460#discussion_r2303380896
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lima-additional-guestagents/package.nix b/pkgs/by-name/li/lima-additional-guestagents/package.nix
> @@ -2,24 +2,17 @@
> [...]
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-90fFsS5jidaovE2iqXfe4T2SgZJz6ScOwPPYxCsCk/k=";
> -  };
> -
> -  vendorHash = "sha256-8S5tAL7GY7dxNdyC+WOrOZ+GfTKTSX84sG8WcSec2Os=";
> +  # Because agents must use the same version as lima, lima's updateScript should also update the shared src.
> +  # nixpkgs-update: no auto update
> +  inherit (callPackage ../lima/source.nix { }) version src vendorHash;

Seems prohibitted

```
building '/nix/store/wn341ncwh1b677342ns1dhj82zq0vsfm-nixpkgs-vet.drv'...
- pkgs/by-name/li/lima-additional-guestagents: File package.nix at line 15 contains the path expression "../lima/source.nix" which may point outside the directory of that package.
  This is undesirable because it creates dependencies between internal paths, making it harder to reorganise Nixpkgs in the future.
  Alternatives include:
  - If you are creating a new version of a package with a common file between versions, consider following the recommendation in https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#recommendation-for-new-packages-with-multiple-versions.
  - If the path being referenced could be considered a stable interface with multiple uses, consider exposing it via a `pkgs` attribute, then taking it as a attribute argument in package.nix.
  - If the path being referenced is internal and has multiple uses, consider passing the file as an explicit `callPackage` argument in `pkgs/top-level/all-packages.nix`.
  - If the path being referenced is internal and will need to be modified independently of the original, consider copying it into the pkgs/by-name/li/lima-additional-guestagents directory.

This PR introduces the problems listed above. Please fix them before merging, otherwise the base branch would break.
```
