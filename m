From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: respect meta.hydraPlatforms
Date: Thu, 26 Mar 2026 12:55:12 +0000
Message-ID: <503721.rc2994689528@nixpkgs.nixlore.dev>
In-Reply-To: <503721.patch.2bf826c902e4@nixpkgs.nixlore.dev>
References: <503721@nixpkgs.nixlore.dev> <503721.patch.2bf826c902e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503721#discussion_r2994689528
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -43,12 +43,17 @@ let
> [...]
> -        if attrNamesOnly then
> -          hydraJob config.test
> -        else
> -          {
> -            ${system} = hydraJob config.test;
> -          };
> +        let
> +          inherit (config) test;

nit: I see 1 reference to `test` and 2 references to `config.test` in the `let` block. Let's either get rid of the `let` or lean more fully into it.
