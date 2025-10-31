From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefer-remote-fetch: fix fetchurl eval
Date: Fri, 31 Oct 2025 04:59:07 +0000
Message-ID: <457086.rc2480166501@nixpkgs.nixlore.dev>
In-Reply-To: <457086.rc2479491789@nixpkgs.nixlore.dev>
References: <457086@nixpkgs.nixlore.dev> <457086.rc2479491789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457086#discussion_r2480166501
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/prefer-remote-fetch/default.nix b/pkgs/build-support/prefer-remote-fetch/default.nix
> @@ -22,6 +22,8 @@ self: super: {
>    fetchrepoproject = args: super.fetchrepoproject ({ preferLocalBuild = false; } // args);
>    fetchs3 = args: super.fetchs3 ({ preferLocalBuild = false; } // args);
>    fetchsvn = args: super.fetchsvn ({ preferLocalBuild = false; } // args);
> -  fetchurl = args: super.fetchurl ({ preferLocalBuild = false; } // args);
> +  fetchurl = args: super.fetchurl (super.lib.extends
> +    (super.lib.toExtension { preferLocalBuild = args.preferLocalBuild or false; })
> +    (super.lib.toFunction args));

Updated. Sorry for the trouble.
