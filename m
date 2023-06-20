From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: rebuild less derivations on nixpkgs/config hash changes.
Date: Tue, 20 Jun 2023 22:16:25 +0000
Message-ID: <238557.rc1235953297@nixpkgs.nixlore.dev>
In-Reply-To: <238557.rc1235608559@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev> <238557.rc1235608559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557#discussion_r1235953297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-version.sh b/nixos/modules/installer/tools/nixos-version.sh
> @@ -7,25 +7,25 @@ case "$1" in
>      exit 1
>      ;;
>    --hash|--revision)
> -    if ! [[ @revision@ =~ ^[0-9a-f]+$ ]]; then
> +    revision="$(jq --raw-output '.nixpkgsRevision // "null"' < /run/current-system/nixos-version.json)"

> a toggle for this script so that parties interested in getting rid of the constant rebuilds could remove the script

we should really turn this on by default. Rebuilding and restarting those handful of configs is creating noise and sometimes even breaking things.
