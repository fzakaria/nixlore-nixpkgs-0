From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speakeasy-cli: 1.636.3 -> 1.761.9
Date: Mon, 27 Apr 2026 11:23:39 +0000
Message-ID: <495461.rc3146865910@nixpkgs.nixlore.dev>
In-Reply-To: <495461.rc3146856190@nixpkgs.nixlore.dev>
References: <495461@nixpkgs.nixlore.dev> <495461.rc3146856190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495461#discussion_r3146865910
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speakeasy-cli/package.nix b/pkgs/by-name/sp/speakeasy-cli/package.nix
> @@ -33,38 +33,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -        exit 0
> -      fi
> -      for platfrom in ${lib.escapeShellArgs finalAttrs.meta.platforms}; do
> +                NEW_VERSION=$(curl --silent https://api.github.com/repos/speakeasy-api/speakeasy/releases/latest | jq --raw-output '.tag_name | ltrimstr("v")')
> +          if [[ "${finalAttrs.version}" = "$NEW_VERSION" ]]; then
> +                  echo "The new version is the same as old"
> +                  exit 0
> +                fi

Yeah I would manually fix it, probably by starting by staging specific lines, and tweaking lines with specific changes you need.
