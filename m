From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddev: fix embedded version, use versionCheckHook
Date: Mon, 15 Sep 2025 10:13:39 +0000
Message-ID: <443090.rc2348514037@nixpkgs.nixlore.dev>
In-Reply-To: <443090.patch.f4051a29d2e3@nixpkgs.nixlore.dev>
References: <443090@nixpkgs.nixlore.dev> <443090.patch.f4051a29d2e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443090#discussion_r2348514037
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dd/ddev/package.nix b/pkgs/by-name/dd/ddev/package.nix
> @@ -47,11 +47,9 @@ buildGoModule rec {
> [...]
>      package = ddev;
> +    version = "ddev version v${version}";
>      command = ''
> -      # DDEV will try to create $HOME/.ddev, so we set $HOME to a temporary
> -      # directory.
> -      export HOME=$(mktemp -d)
> -      ddev --version
> +      HOME=$(mktemp -d) ddev --version

Perhaps we can use `versionCheckHook` (in combination with `writableTmpDirAsHomeHook`) ?
