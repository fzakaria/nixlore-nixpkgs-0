From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: avoid throwing for invalid platforms combinations in CI
Date: Sun, 20 Jul 2025 15:03:27 +0000
Message-ID: <426645.rc2217854534@nixpkgs.nixlore.dev>
In-Reply-To: <426645.rc2217328386@nixpkgs.nixlore.dev>
References: <426645@nixpkgs.nixlore.dev> <426645.rc2217328386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426645#discussion_r2217854534
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/elixir/generic-builder.nix b/pkgs/development/interpreters/elixir/generic-builder.nix
> @@ -70,82 +73,84 @@ let
> [...]
> -      cp -R "$d/lib" "$out/lib/elixir/$d"
> -    done
> -  '';
> +if !config.allowAliases && !bothAssert then
> +  # Don't throw without aliases to not break CI.
> +  null
> +else
> +  assert assertMsg bothAssert compatibilityMsg;

Thank you for explanation. The `assertIf` is exactly what I was referring to, but in the end it makes sense. Even though it would be better if we had a trace of this deferring implementation in code directly by commenting a TODO, but I approved this PR.
