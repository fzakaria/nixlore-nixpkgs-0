From: "state-plumber" <state-plumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selfci: 0-unstable-2026-01-17 -> 0.5.0
Date: Mon, 20 Apr 2026 08:21:15 +0000
Message-ID: <490007.rc3109210080@nixpkgs.nixlore.dev>
In-Reply-To: <490007.rc3089492313@nixpkgs.nixlore.dev>
References: <490007@nixpkgs.nixlore.dev> <490007.rc3089492313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490007#discussion_r3109210080
X-GitHub-Login: state-plumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/selfci/package.nix b/pkgs/by-name/se/selfci/package.nix
> @@ -1,32 +1,30 @@
> [...]
> +  fetchFromRadicle,
>    nix-update-script,
>    rustPlatform,
>    git,
>    makeWrapper,
> +  cargoHash ? "sha256-4fCQCEgT9uDnPx9YkShcwHQdgfOMr09IENb65mxJjPo=",
> +  hash ? "sha256-XiJ2BqkNfapqP7j4+cdaEbBgdG6joc6KbgXqNlLpR1Y=",
> +  version ? "0.4.0",

I don't think its a good idea. `cargoHash`, `hash` and `version` are not values that can be specified indepently from each other. Just hardcode them as usual and if overriding them is clunky then the work-around should be a function that hides the clunky stuff. That's not to say there shouldn't be conversation on how to make overriding easier.
