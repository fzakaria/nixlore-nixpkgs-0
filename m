From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex: add voice support
Date: Thu, 08 Oct 2026 23:55:09 +0000
Message-ID: <566925.rc4225320377@nixpkgs.nixlore.dev>
In-Reply-To: <566925.rc4204366641@nixpkgs.nixlore.dev>
References: <566925@nixpkgs.nixlore.dev> <566925.rc4204366641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566925#discussion_r4225320377
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -120,23 +205,49 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +            resourcesDir = "codex-resources";
> +          }
> +        )
> +      } \
> +      $out/codex-package.json
> +
> +    install -d $out/codex-path
> +    ln -s ${lib.getExe ripgrep} $out/codex-path/rg

Daemon mode requires it, yes: https://github.com/openai/codex/blob/d27764b82f7118f674371e6d6e76271d9d606edb/codex-rs/app-server-daemon/src/prepare_install.rs#L443 (see below for bwrap).

I personally think it's messy implementation on their part, but we have to accommodate and I don't want to fix their whole worldview about what a proper package looks like.

---

You may ask: why do we even construct this package metadata in the first place. It kinda works with daemon mode off (which we disabled... for now?) That's because their voice support currently [requires](https://github.com/openai/codex/blob/d27764b82f7118f674371e6d6e76271d9d606edb/codex-rs/realtime-webrtc/src/session.rs#L100) it present.
