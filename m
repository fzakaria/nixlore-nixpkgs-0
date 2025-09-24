From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: Replace rec with finalAttrs; add djds@ to maintainers
Date: Wed, 24 Sep 2025 07:43:51 +0000
Message-ID: <445402.rc2374795816@nixpkgs.nixlore.dev>
In-Reply-To: <445402.patch.003ccb5827aa@nixpkgs.nixlore.dev>
References: <445402@nixpkgs.nixlore.dev> <445402.patch.003ccb5827aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445402#discussion_r2374795816
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restic/package.nix b/pkgs/by-name/re/restic/package.nix
> @@ -60,15 +60,16 @@ buildGoModule rec {
>  
>    meta = with lib; {
>      homepage = "https://restic.net";
> -    changelog = "https://github.com/restic/restic/blob/${src.rev}/CHANGELOG.md";
> +    changelog = "https://github.com/restic/restic/blob/${finalAttrs.src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/restic/restic/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
