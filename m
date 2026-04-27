From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speakeasy-cli: 1.636.3 -> 1.761.9
Date: Mon, 27 Apr 2026 11:21:41 +0000
Message-ID: <495461.rc3146856190@nixpkgs.nixlore.dev>
In-Reply-To: <495461.patch.3d4195106d99@nixpkgs.nixlore.dev>
References: <495461@nixpkgs.nixlore.dev> <495461.patch.3d4195106d99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495461#discussion_r3146856190
X-GitHub-Login: eveeifyeve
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

I don't know what is up with the indentation, every time I run `nix fmt` there is no fixes to indentation. I have been having this issue for a while now and it's starting to get really annoying.

I haven't talked about it to anyone yet, but I am thinking about messaging someone who knows `nixfmt` really well/or in a room to see if there is something I can do to fix it or it needs to be an issue.
