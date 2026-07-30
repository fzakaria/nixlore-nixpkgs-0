From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashunit: update 0.40.0 -> 0.44.0
Date: Thu, 30 Jul 2026 08:33:58 +0000
Message-ID: <547099.rc3681222175@nixpkgs.nixlore.dev>
In-Reply-To: <547099.rc3681117954@nixpkgs.nixlore.dev>
References: <547099@nixpkgs.nixlore.dev> <547099.rc3681117954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547099#discussion_r3681222175
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bashunit/package.nix b/pkgs/by-name/ba/bashunit/package.nix
> @@ -82,9 +77,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>      writableTmpDirAsHomeHook
>    ];
> +
>    doInstallCheck = true;
> +
>    versionCheckKeepEnvironment = [
>      "HOME"
> +    "PATH"

@drupol Otherwise the `versionCheckHook` fails on darwin as the wrapper seems to need the PATH env to execute `bashunit --version`.
