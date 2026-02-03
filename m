From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reposilitePlugins.*: add pname
Date: Tue, 03 Feb 2026 21:46:38 +0000
Message-ID: <486696.rc2761139833@nixpkgs.nixlore.dev>
In-Reply-To: <486696.patch.346ae7147c5c@nixpkgs.nixlore.dev>
References: <486696@nixpkgs.nixlore.dev> <486696.patch.346ae7147c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486696#discussion_r2761139833
X-GitHub-Login: Hythera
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

Some plugin systems in Nix use the prefix, some don't. Not sure which one is better here.
