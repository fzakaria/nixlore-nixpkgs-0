From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rauthy: init at 0.33.4
Date: Tue, 13 Jan 2026 23:16:06 +0000
Message-ID: <479769.rc2688420599@nixpkgs.nixlore.dev>
In-Reply-To: <479769.patch.43ad34a7d152@nixpkgs.nixlore.dev>
References: <479769@nixpkgs.nixlore.dev> <479769.patch.43ad34a7d152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479769#discussion_r2688420599
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +      HOME=$(mktemp -d) wasm-pack -v build --out-dir $out/wasm/spow --no-pack --out-name spow --features spow
> +      HOME=$(mktemp -d) wasm-pack -v build --out-dir $out/wasm/md --no-pack --out-name md --features md
> +
> +      runHook postBuild
> +    '';
> +
> +    # Do not run "cargoInstallPostBuildHook"
> +    installPhase = "true";

This is not documented, but usually you can find a variable that guards a running phase in a setup hook: https://github.com/NixOS/nixpkgs/blob/63f6f2e6e3441b2558403d817c63e8a077b4e21f/pkgs/build-support/rust/hooks/cargo-install-hook.sh#L51.

```suggestion
    dontCargoInstall = true;
```

Can you indicate in the comment the reason for not running this hook?
