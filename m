From: "different-name" <different-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spinshare: init at 3.32.1
Date: Wed, 22 Jul 2026 22:04:58 +0000
Message-ID: <544470.rc3634139237@nixpkgs.nixlore.dev>
In-Reply-To: <544470.rc3631227887@nixpkgs.nixlore.dev>
References: <544470@nixpkgs.nixlore.dev> <544470.rc3631227887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544470#discussion_r3634139237
X-GitHub-Login: different-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spinshare/package.nix b/pkgs/by-name/sp/spinshare/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    maintainers = with lib.maintainers; [ different-name ];
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = "spinshare";
> +  };
> +}).overrideAttrs
> +  {
> +    strictDeps = true;
> +  }

`strictDeps = true` is required on all new derivations in nixpkgs, but it's not passed on by `buildFHSEnv`, so packages like [graphite-cli](https://github.com/NixOS/nixpkgs/blob/241313f4e8e508cb9b13278c2b0fa25b9ca27163/pkgs/by-name/gr/graphite-cli/package.nix#L127) use `overrideAttrs`

I agree that this is weird and messy though, definitely needs a fix outside of this PR
