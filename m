From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyreqwest: fix build with system libs
Date: Sat, 07 Nov 2026 07:06:51 +0000
Message-ID: <584288.rc4500600905@nixpkgs.nixlore.dev>
In-Reply-To: <584288.patch.fbcd2180ca8f@nixpkgs.nixlore.dev>
References: <584288@nixpkgs.nixlore.dev> <584288.patch.fbcd2180ca8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584288#discussion_r4500600905
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyreqwest/default.nix b/pkgs/development/python-modules/pyreqwest/default.nix
> @@ -12,6 +12,9 @@
>    pytestCheckHook,
>    requests-toolbelt,
>    rustPlatform,
> +  pkg-config,
> +  aws-lc,
> +  pkgsHostTarget,

I would prefer
```suggestion
  zstd-c,
```
and putting `zstd-c = pkgsHostTarget.zstd` in `python-packages.nix`.
