From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termirs: init at 0.2.0
Date: Wed, 19 Nov 2025 10:15:13 +0000
Message-ID: <453751.rc2541373991@nixpkgs.nixlore.dev>
In-Reply-To: <453751.patch.f012a21caf3a@nixpkgs.nixlore.dev>
References: <453751@nixpkgs.nixlore.dev> <453751.patch.f012a21caf3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453751#discussion_r2541373991
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termirs/package.nix b/pkgs/by-name/te/termirs/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-yQ9WmvnIJJHhhXNTHZeHGz2uYVAxuFPf2U1WzybjJqU=";
> +  };
> +
> +  cargoHash = "sha256-J/TgFi0iyhaj9/aF3Gd46PNq/QE+hQfF2YawbJf/5AA=";
> +
> +  passthru.updateScript = nix-update-script { };
> +

```suggestion

  # Try to access network stack in sandboxed darwin
  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
    "--skip=async_ssh_client::tests::test_connect_embedded_server"
    # Failed tests
  ];

```
