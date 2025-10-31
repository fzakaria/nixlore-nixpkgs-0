From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: pass `lib` to config function
Date: Fri, 31 Oct 2025 19:06:36 +0000
Message-ID: <457120.rc2482427658@nixpkgs.nixlore.dev>
In-Reply-To: <457120@nixpkgs.nixlore.dev>
References: <457120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457120#discussion_r2482427658
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -131,6 +131,35 @@
> [...]
> +        }
> +
> +    Or, if you need configuration that works with both 25.11 and 25.05:
> +
> +        { pkgs, ... }@args:
> +        let
> +          lib = args.lib or pkgs.lib;
> +        in

I believe this can be simplified to
```suggestion
        { pkgs, lib ? pkgs.lib, ... }:
```
