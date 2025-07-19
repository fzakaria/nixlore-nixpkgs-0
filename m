From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: avoid throwing for invalid platforms combinations in CI
Date: Sat, 19 Jul 2025 14:07:44 +0000
Message-ID: <426645.rc2217328386@nixpkgs.nixlore.dev>
In-Reply-To: <426645.patch.093e7390f139@nixpkgs.nixlore.dev>
References: <426645@nixpkgs.nixlore.dev> <426645.patch.093e7390f139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426645#discussion_r2217328386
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

Based on the description of the PR, I think you just need to switch between fail-fast and fail-safe. Correct me if I'm wrong! So, can we define an `assert` function that can switch between the fail-fast and fail-safe to make sure the condition of `if` is exactly the same as the condition of assertion? It will also help you avoid redundant if-else all over this PR.
