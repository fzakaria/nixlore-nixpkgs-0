From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Thu, 08 Oct 2026 13:41:04 +0000
Message-ID: <571418.rc4219672383@nixpkgs.nixlore.dev>
In-Reply-To: <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev> <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#discussion_r4219672383
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Open-source, native image editor with layered PSD/PSB support";
> +    homepage = "https://github.com/storytold/photocraft";
> +    changelog = "https://github.com/storytold/photocraft/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.asl20;

Its `MIT OR Apache-2.0` ([source](https://github.com/storytold/photocraft/blob/c9a7d26f6a063de4c1bbd346b860d791fd3467af/Cargo.toml#L9)): write

```nix
license = with lib.licenses; OR [ mit asl20 ];
```
