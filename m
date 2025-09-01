From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flare-signal: 0.16.3 -> 0.17.0
Date: Mon, 01 Sep 2025 02:41:08 +0000
Message-ID: <432651.rc2312781996@nixpkgs.nixlore.dev>
In-Reply-To: <432651.patch.6d48c1b7bc9e@nixpkgs.nixlore.dev>
References: <432651@nixpkgs.nixlore.dev> <432651.patch.6d48c1b7bc9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432651#discussion_r2312781996
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flare-signal/package.nix b/pkgs/by-name/fl/flare-signal/package.nix
> @@ -14,31 +16,56 @@
> [...]
>  }:
>  
> +let
> +  presage = fetchFromGitHub {
> +    owner = "whisperfish";
> +    repo = "presage";
> +    # match with commit from Cargo.toml
> +    rev = "123c1f926e359c21b34d099279ee8a92462ce96d";

Use `jq` to compare this against the revision in e.g. `de.schmidhuberj.Flare.json` and exit if they don't match. See e.g. what deltachat-desktop does.
