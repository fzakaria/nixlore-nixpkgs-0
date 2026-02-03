From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reposilitePlugins.*: add pname
Date: Tue, 03 Feb 2026 21:51:07 +0000
Message-ID: <486696.rc2761153471@nixpkgs.nixlore.dev>
In-Reply-To: <486696.rc2761139833@nixpkgs.nixlore.dev>
References: <486696@nixpkgs.nixlore.dev> <486696.rc2761139833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486696#discussion_r2761153471
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reposilite/plugins.nix b/pkgs/by-name/re/reposilite/plugins.nix
> @@ -18,9 +18,13 @@ makeScopeWithSplicing' {
> [...]
> -          { name, hash }:
> +          {
> +            name,
> +            hash,
> +          }:
>            let
>              inherit (reposilite) version;
> +            pname = "reposilite-plugin-${name}";

The prefix should generally end up in the derivation `name` at some point, but it should be avoided to set them as part of `pname`. But this is more of an opinion of mine than anything we have defined in nixpkgs. I'm currently sketching up some ideas of how to handle them, but nothing concrete yet.
