From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nspawn-container: move sandbox workarounds to testing module
Date: Mon, 07 Sep 2026 19:30:25 +0000
Message-ID: <560992.rc3952219508@nixpkgs.nixlore.dev>
In-Reply-To: <560992.patch.f46a750473fc@nixpkgs.nixlore.dev>
References: <560992@nixpkgs.nixlore.dev> <560992.patch.f46a750473fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560992#discussion_r3952219508
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
> @@ -235,7 +235,8 @@ def run(
>                      "-i",
>                      root_dir / "var/empty",
>                  ],
> -                check=True,
> +                # Ephemeral containers won't have the above directory.
> +                check=False,

Shouldn't we check for the ephemeral flag being set or this directory existing instead?
