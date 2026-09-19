From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evebox: 0.18.2 -> 0.28.0; bundle web UI
Date: Sat, 19 Sep 2026 12:07:21 +0000
Message-ID: <564817.rc4053131626@nixpkgs.nixlore.dev>
In-Reply-To: <564817.patch.5808f7e872de@nixpkgs.nixlore.dev>
References: <564817@nixpkgs.nixlore.dev> <564817.patch.5808f7e872de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564817#discussion_r4053131626
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evebox/package.nix b/pkgs/by-name/ev/evebox/package.nix
> @@ -1,29 +1,90 @@
> [...]
> -  };
> -})
> +rustPlatform.buildRustPackage (
> +  finalAttrs:
> +  let
> +    evebox-webapp = buildNpmPackage {
> +      pname = "evebox-webapp";
> +      inherit (finalAttrs) version src;

```suggestion
      inherit (finalAttrs) version src;
      __structuredAttrs = true;
```
