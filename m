From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] treewide: move env variable(s) into env for structuredAttrs (H-J)
Date: Sat, 14 Feb 2026 21:46:17 +0000
Message-ID: <490081.rc2807960070@nixpkgs.nixlore.dev>
In-Reply-To: <490081.patch.255249f73d6a@nixpkgs.nixlore.dev>
References: <490081@nixpkgs.nixlore.dev> <490081.patch.255249f73d6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490081#discussion_r2807960070
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxcd/package.nix b/pkgs/by-name/fl/fluxcd/package.nix
> @@ -48,7 +48,7 @@ buildGoModule rec {
>  
>    # Required to workaround test error:
>    #   panic: mkdir /homeless-shelter: permission denied
> -  HOME = "$TMPDIR";
> +  env.HOME = "$TMPDIR";

I think it would be cleaner to remove this env. variable and use `writableTmpDirAsHomeHook`.
