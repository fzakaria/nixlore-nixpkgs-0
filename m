From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woomer: unbreak on aarch64-linux
Date: Wed, 18 Mar 2026 16:20:30 +0000
Message-ID: <492423.rc2954662637@nixpkgs.nixlore.dev>
In-Reply-To: <492423.patch.623d2ed3a065@nixpkgs.nixlore.dev>
References: <492423@nixpkgs.nixlore.dev> <492423.patch.623d2ed3a065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492423#discussion_r2954662637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/woomer/package.nix b/pkgs/by-name/wo/woomer/package.nix
> @@ -22,7 +21,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      hash = "sha256-LcL43Wq+5d7HPsm2bEK0vZsjP/dixtNhMKywXMi4ODw=";
>    };
>  
> -  cargoHash = "sha256-xll/A0synEsXy9kPThA3bR8LRuAOQH0T6CAfIEoYJ0w=";
> +  cargoPatches = [
> +    # added because the maintainer isn't responding
> +    # resolves https://github.com/raylib-rs/raylib-rs/issues/74
> +    # remove when https://github.com/coffeeispower/woomer/pull/30 is merged

```suggestion
    # fix compilation on aarch64
    # remove when https://github.com/coffeeispower/woomer/pull/30 is merged
```
