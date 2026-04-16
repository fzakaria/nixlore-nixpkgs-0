From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: 1.11.0 -> 1.15.0
Date: Thu, 16 Apr 2026 11:26:46 +0000
Message-ID: <510296.rc3092826046@nixpkgs.nixlore.dev>
In-Reply-To: <510296.patch.f983beed685b@nixpkgs.nixlore.dev>
References: <510296@nixpkgs.nixlore.dev> <510296.patch.f983beed685b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510296#discussion_r3092826046
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/revive/package.nix b/pkgs/by-name/re/revive/package.nix
> @@ -1,58 +1,45 @@
> [...]
> +    longDescription = "Drop-in replacement for golint. Revive provides a framework for development of custom rules, and lets you define a strict preset for enhancing your development & code review processes";
>      homepage = "https://revive.run";
> +    downloadPage = "https://github.com/mgechev/revive";
>      license = lib.licenses.mit;
> -    maintainers = [ ];
> +    maintainers = with lib.maintainers; [ andrewfield ];
> +    mainProgram = "revive";
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

`buildGoModule` already sets a default `meta.platforms` (`go.meta.platforms` with `lib.platforms.all` fallback; see `pkgs/build-support/go/module.nix:406-410`). Overriding it with `lib.platforms.linux ++ lib.platforms.darwin` unnecessarily restricts availability (e.g., FreeBSD) unless there’s a known limitation. Consider dropping this `platforms` override and relying on the `buildGoModule` default.
