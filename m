From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prs: fix sandbox build on darwin, modernize
Date: Sat, 08 Nov 2025 03:17:06 +0000
Message-ID: <456387.rc2506082321@nixpkgs.nixlore.dev>
In-Reply-To: <456387.patch.9f0321046e68@nixpkgs.nixlore.dev>
References: <456387@nixpkgs.nixlore.dev> <456387.patch.9f0321046e68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456387#discussion_r2506082321
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prs/package.nix b/pkgs/by-name/pr/prs/package.nix
> @@ -48,15 +56,23 @@ rustPlatform.buildRustPackage rec {
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
>    meta = {
>      description = "Secure, fast & convenient password manager CLI using GPG and git to sync";
>      homepage = "https://gitlab.com/timvisee/prs";
> -    changelog = "https://gitlab.com/timvisee/prs/-/blob/v${version}/CHANGELOG.md";
> +    changelog = "https://gitlab.com/timvisee/prs/-/blob/v${finalAttrs.version}/CHANGELOG.md";

```suggestion
    changelog = "https://gitlab.com/timvisee/prs/-/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
