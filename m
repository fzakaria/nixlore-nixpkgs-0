From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux/hardening: miscellaneous config updates
Date: Fri, 23 Jan 2026 14:21:53 +0000
Message-ID: <474719.rc2721402426@nixpkgs.nixlore.dev>
In-Reply-To: <474719.patch.9d114360bff6@nixpkgs.nixlore.dev>
References: <474719@nixpkgs.nixlore.dev> <474719.patch.9d114360bff6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474719#discussion_r2721402426
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/hardened/config.nix b/pkgs/os-specific/linux/kernel/hardened/config.nix
> @@ -56,6 +56,9 @@ assert (lib.versionAtLeast version "4.9");
>    # Enable init_on_free by default
>    INIT_ON_FREE_DEFAULT_ON = whenAtLeast "5.3" yes;
>  
> +  # Initialize all stack variables on function entry
> +  INIT_STACK_ALL_ZERO = whenAtLeast "5.9" yes;

```suggestion
  INIT_STACK_ALL_ZERO = yes;
```

5.10 is the oldest we support.
