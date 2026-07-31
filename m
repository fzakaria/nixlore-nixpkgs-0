From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxyman: add darwin support
Date: Fri, 31 Jul 2026 17:46:48 +0000
Message-ID: <547567.rc3692318074@nixpkgs.nixlore.dev>
In-Reply-To: <547567.patch.9db0983ad276@nixpkgs.nixlore.dev>
References: <547567@nixpkgs.nixlore.dev> <547567.patch.9db0983ad276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547567#discussion_r3692318074
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxyman/darwin.nix b/pkgs/by-name/pr/proxyman/darwin.nix
> @@ -0,0 +1,48 @@
> [...]
> +  sourceRoot = ".";
> +
> +  nativeBuildInputs = [
> +    _7zz
> +    makeWrapper
> +  ];
> +
> +  unpackCmd = "7zz x -snld -xr'!*:com.apple.*' $curSrc";

You could use `undmg` which sets up its own unpack hook and doesn't need an explicit command. See https://github.com/NixOS/nixpkgs/blob/77c2f92d6e73220b3994f1d6b7786f42d580e7ad/pkgs/by-name/p4/p4v/darwin.nix for example
