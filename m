From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyaskalono: fix build by supplying zstd
Date: Wed, 11 Nov 2026 02:32:04 +0000
Message-ID: <586359.rc4533271240@nixpkgs.nixlore.dev>
In-Reply-To: <586359.patch.b2e756148ce6@nixpkgs.nixlore.dev>
References: <586359@nixpkgs.nixlore.dev> <586359.patch.b2e756148ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586359#discussion_r4533271240
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyaskalono/default.nix b/pkgs/development/python-modules/pyaskalono/default.nix
> @@ -4,13 +4,15 @@
>    fetchFromGitHub,
>    pytestCheckHook,
>    rustPlatform,
> -  nix-update-script,
> +  pkg-config,
> +  pkgsHostTarget,

```suggestion
  zstd,
```
and put `inherit (pkgs) zstd` in `python-packages.nix`.
