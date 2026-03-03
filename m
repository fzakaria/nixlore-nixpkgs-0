From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Tue, 03 Mar 2026 22:11:31 +0000
Message-ID: <490985.rc2880758448@nixpkgs.nixlore.dev>
In-Reply-To: <490985.rc2859072835@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.rc2859072835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r2880758448
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtraefikplugin/default.nix b/pkgs/build-support/fetchtraefikplugin/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +      name
> +      ;
> +
> +    # Every single published Traefik plugin starts its version string with 'v'.
> +    url = "https://plugins.traefik.io/public/download/${moduleName}/v${version}";
> +    extension = "zip";
> +    stripRoot = false;
> +    postFetch = ''

I really don't remember the context around my comment. The only plugin I've used is 
```nix
fetchTraefikPlugin {
  plugin = "traefik-oidc-auth";
  owner = "sevensolutions";
  version = "0.17.0";
  hash = "sha256-sz32SdPneLFhfXJA5gubLLp6vW7jGmx+wlRkRhV8dAo=";
}
```
