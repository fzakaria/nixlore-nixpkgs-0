From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Mon, 02 Feb 2026 21:24:25 +0000
Message-ID: <444217.rc2756166141@nixpkgs.nixlore.dev>
In-Reply-To: <444217.patch.4822857ceea4@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev> <444217.patch.4822857ceea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#discussion_r2756166141
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
> @@ -0,0 +1,207 @@
> [...]
> +    homepage = "https://github.com/unageek/graphest";
> +    changelog = "https://github.com/unageek/graphest/releases";
> +    downloadPage = "https://github.com/unageek/graphest/releases";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ulysseszhan ];
> +  };
> +
> +  graph = rustPlatform.buildRustPackage (finalAttrs: {

It'd be really nice if you'd simply define this in the `passthru` (but please use a different `finalAttrs` variable :)). You could then use in `buildInputs` the attribute `finalAttrs.finalPackage.passthru.graph`. You could also use inside the definition of `passthru.graph` the following:

```nix
{
  inherit (finalAttrs) version src patches;
}
```

This will allow users to override the `graphest.graph` derivation and it will be used automatically in the top-level `graphest` derivation.
