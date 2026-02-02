From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/malloc: warn when passing old Scudo options
Date: Mon, 02 Feb 2026 17:33:19 +0000
Message-ID: <474481.rc2755488778@nixpkgs.nixlore.dev>
In-Reply-To: <474481.patch.8cd06c7ea82f@nixpkgs.nixlore.dev>
References: <474481@nixpkgs.nixlore.dev> <474481.patch.8cd06c7ea82f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474481#discussion_r2755488778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/malloc.nix b/nixos/modules/config/malloc.nix
> @@ -122,6 +122,32 @@ in
>    };
> 
>    config = lib.mkIf (cfg.provider != "libc") {
> +    # Legacy (LLVM < 13) Scudo uses CamelCase options.
> +    # Standalone (LLVM >= 13) Scudo uses snake_case options.
> +    # NixOS switched in 25.11: https://github.com/NixOS/nixpkgs/pull/444605
> +    # We should throw a warning to assist with migration.

```suggestion
```
We log a warning as throw would abort the entire evaluation.
