From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: rebuild less derivations on nixpkgs/config hash changes.
Date: Tue, 20 Jun 2023 21:21:06 +0000
Message-ID: <238557.rc1235907187@nixpkgs.nixlore.dev>
In-Reply-To: <238557.rc1235608559@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev> <238557.rc1235608559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557#discussion_r1235907187
X-GitHub-Login: r-vdp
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

What is the use-case for executing a script from a non-active nixos closure? Do you have any visibility on where this is used? I can think of deployment tools maybe.
I do also think though that parsing a top-level JSON file that has this data seems easier and safer than relying on the output of a script that you need to go look for. It's not very obvious either that that script exists if you didn't already know about it.
If we do choose to change this behaviour, we should probably include an entry in the release notes then.
