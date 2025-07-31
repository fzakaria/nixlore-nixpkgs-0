From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: add jq to PATH
Date: Thu, 31 Jul 2025 13:17:54 +0000
Message-ID: <429759.rc2245377300@nixpkgs.nixlore.dev>
In-Reply-To: <429759.patch.80afe79aceb9@nixpkgs.nixlore.dev>
References: <429759@nixpkgs.nixlore.dev> <429759.patch.80afe79aceb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429759#discussion_r2245377300
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
> @@ -45,6 +45,9 @@
>      # Some compression/archiver tools.
>      pkgs.unzip
>      pkgs.zip
> +
> +    # Some utilities
> +    pkgs.jq # needed for closureInfo and disko without deps

Can we just get rid of the "needed for" comment or something? It's not accurate about `closureInfo` because it's not actually providing the needed `dev` output, and I'm not sure nixpkgs needs to be mentioning obscure use cases of external projects.
