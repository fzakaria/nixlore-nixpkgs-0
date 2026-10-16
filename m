From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Fri, 16 Oct 2026 21:44:58 +0000
Message-ID: <569770.rc4299651082@nixpkgs.nixlore.dev>
In-Reply-To: <569770.patch.5253ee8797e6@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.patch.5253ee8797e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4299651082
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -104,116 +104,82 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    darwin.autoSignDarwinBinariesHook
>    ];
>  
> +  env.MODELS_DEV_API_JSON = "${models-dev}/dist/_api.json";
> +  env.OPENCODE_DISABLE_MODELS_FETCH = true;
> +  env.OPENCODE_VERSION = finalAttrs.version;
> +  env.OPENCODE_CHANNEL = "prod";
> +  env.NODE_OPTIONS = "--max-old-space-size=4096";

```suggestion
  env = {
    MODELS_DEV_API_JSON = "${models-dev}/dist/_api.json";
    OPENCODE_DISABLE_MODELS_FETCH = true;
    OPENCODE_VERSION = finalAttrs.version;
    OPENCODE_CHANNEL = "prod";
    NODE_OPTIONS = "--max-old-space-size=4096";
  };
```
Please don't reorder everything for the sake of reordering
