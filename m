From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] COSMIC Stable 1.10.0
Date: Sun, 11 Oct 2026 10:45:47 +0000
Message-ID: <572347.rc4241277156@nixpkgs.nixlore.dev>
In-Reply-To: <572347.patch.cd3c57582b10@nixpkgs.nixlore.dev>
References: <572347@nixpkgs.nixlore.dev> <572347.patch.cd3c57582b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572347#discussion_r4241277156
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
> @@ -55,13 +57,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  justFlags = [
> +    "--set"
> +    "prefix"
> +    (placeholder "out")
> +    "--set"
> +    "cargo-target-dir"
> +    "target/${stdenv.hostPlatform.rust.cargoShortTarget}"
>    ];

```suggestion
dontUseJustBuild = true;
dontUseJustCheck = true;
```

Without them I had the `cosmic-comp` build fail, because of the added `just` hooks. We now install through `just` but still compile natively.

I think we still want to keep our build probably, because the `just` build doesn't build with `--no-default-features` and thus also wouldn't support the optional feature flags. 


Edit: The change should be lines `68` and on, not on `65-66`.
