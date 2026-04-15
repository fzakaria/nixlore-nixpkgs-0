From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: 1.11.0 -> 1.15.0
Date: Wed, 15 Apr 2026 18:24:08 +0000
Message-ID: <510296.rc3088556220@nixpkgs.nixlore.dev>
In-Reply-To: <510296.patch.f983beed685b@nixpkgs.nixlore.dev>
References: <510296@nixpkgs.nixlore.dev> <510296.patch.f983beed685b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510296#discussion_r3088556220
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/revive/package.nix b/pkgs/by-name/re/revive/package.nix
> @@ -1,58 +1,40 @@
> [...]
> +    longDescription = "Drop-in replacement for golint. Revive provides a framework for development of custom rules, and lets you define a strict preset for enhancing your development & code review processes";
>      homepage = "https://revive.run";
> +    downloadPage = "https://github.com/mgechev/revive";
>      license = lib.licenses.mit;
> -    maintainers = [ ];
> +    maintainers = with lib.maintainers; [ andrewfield ];
> +    mainProgram = "revive";
> +    platforms = lib.platforms.linux;

Setting `meta.platforms = lib.platforms.linux` is a behavior change (previously this package was implicitly available on other platforms, including Darwin). Unless there is a known build/runtime limitation, consider either removing this restriction or broadening it (e.g., `platforms = lib.platforms.unix` / `platforms = lib.platforms.all`) and handling any platform-specific issues explicitly.
