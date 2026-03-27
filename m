From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: respect meta.hydraPlatforms
Date: Fri, 27 Mar 2026 10:17:04 +0000
Message-ID: <503721.rc3000139904@nixpkgs.nixlore.dev>
In-Reply-To: <503721.rc2994845880@nixpkgs.nixlore.dev>
References: <503721@nixpkgs.nixlore.dev> <503721.rc2994845880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503721#discussion_r3000139904
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -58,12 +63,17 @@ let
> [...]
> -              ${system} = hydraJob config.driver;
> -            };
> +          let
> +            inherit (config) driver;
> +          in
> +          lib.optionalAttrs (builtins.elem system (getPlatforms driver)) (
> +            if attrNamesOnly then
> +              hydraJob driver

I'm interpreting this as a decline to review (which is OK - don't get me wrong!) and not as blocking this patch: while I understand the argument of prefering a totally different solution, this approach solves a _real_ problem of a test-driver option being flat-out ignored when we actually need this option now after the introduction of the nspawn backend.
