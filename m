From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: avoid throwing for invalid platforms combinations in CI
Date: Sat, 19 Jul 2025 14:27:54 +0000
Message-ID: <426645.rc2217333005@nixpkgs.nixlore.dev>
In-Reply-To: <426645.rc2217328386@nixpkgs.nixlore.dev>
References: <426645@nixpkgs.nixlore.dev> <426645.rc2217328386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426645#discussion_r2217333005
X-GitHub-Login: wolfgangwalther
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

> So, can we define an `assert` function that can switch between the fail-fast and fail-safe to make sure the condition of `if` is exactly the same as the condition of assertion?

If you look closer, these patterns are not the same in every case. The `assert` is not always the first thing in `else` directly. Sometimes it's much deeper down. So the helper can't extract the assert itself.

The only thing that's similar is `if !config.allowAliases && !condition then null else`. But I can't use `config.allowAliases` in `lib/`.. and now the benefit of writing up a helper in `lib/`diminishes a lot..
