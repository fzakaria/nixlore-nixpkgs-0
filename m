From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circleci-cli: 0.1.38646 -> 1.0.48571
Date: Wed, 02 Sep 2026 10:59:09 +0000
Message-ID: <551184.rc3913377398@nixpkgs.nixlore.dev>
In-Reply-To: <551184.patch.90854367dd66@nixpkgs.nixlore.dev>
References: <551184@nixpkgs.nixlore.dev> <551184.patch.90854367dd66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551184#discussion_r3913377398
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/circleci-cli/package.nix b/pkgs/by-name/ci/circleci-cli/package.nix
> @@ -25,17 +27,17 @@ buildGoModule (finalAttrs: {
> [...]
>      "-w"
> -    "-X github.com/CircleCI-Public/circleci-cli/version.Version=${finalAttrs.version}"
> -    "-X github.com/CircleCI-Public/circleci-cli/version.Commit=${finalAttrs.src.rev}"
> -    "-X github.com/CircleCI-Public/circleci-cli/version.packageManager=nix"
> +    "-X main.version=${finalAttrs.version}"
>    ];
>  
>    postInstall = ''

I realize this isn't exactly part of the change you're trying to make here, but it should probably be gated behind this check to unbreak cross builds. [Alternatively you can use qemu-user to compensate](https://github.com/NixOS/nixpkgs/blob/5dfba6236110080a54247d6460bc2ff5dda939cc/pkgs/by-name/st/starship/package.nix#L35-L46)

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform == stdenv.hostPlatform) ''
```
