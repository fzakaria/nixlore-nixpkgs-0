From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lore, nixos/loreserver, nixosTests.loreserver: init at 0.8.4
Date: Sat, 27 Jun 2026 15:35:19 +0000
Message-ID: <532842.rc3486305955@nixpkgs.nixlore.dev>
In-Reply-To: <532842.patch.9d27e438e50c@nixpkgs.nixlore.dev>
References: <532842@nixpkgs.nixlore.dev> <532842.patch.9d27e438e50c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532842#discussion_r3486305955
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lore/package.nix b/pkgs/by-name/lo/lore/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  cargoBuildFlags = [
> +    "--package=lore-client"
> +    "--package=lore-server"
> +  ];
> +
> +  # This is a workaround; otherwise, these two --cfg flags get lost due to
> +  # cargoSetupHook's rustflags logic.
> +  env.RUSTFLAGS = "--cfg tokio_unstable --cfg uuid_unstable -Cforce-frame-pointers=yes";

```suggestion
  env = {
    RUSTFLAGS = "--cfg tokio_unstable --cfg uuid_unstable -Cforce-frame-pointers=yes";
    VERGEN_IDEMPOTENT = "true";
  };
```

`VERGEN_IDEMPOTENT` is quite important for reproducible builds

consider setting LORE_BUILD_VERSION_NAME as well, cause otherwise it tries to fetch the version using `lore` CLI which fails (and consequently creates a chicken-and-egg problem for packaging)

I set it to the version number but idk if it's quite right:
```
LORE_BUILD_VERSION_NAME = finalAttrs.version;
```
