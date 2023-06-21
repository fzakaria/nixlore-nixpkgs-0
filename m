From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: rebuild less derivations on nixpkgs/config hash changes.
Date: Wed, 21 Jun 2023 12:35:20 +0000
Message-ID: <238557.rc1236929990@nixpkgs.nixlore.dev>
In-Reply-To: <238557.rc1235608559@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev> <238557.rc1235608559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557#discussion_r1236929990
X-GitHub-Login: xaverdh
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

So a good way forward would be to guard this with a configuration switch for the time being while additionally adding a `json` file to the configuration for any tooling that wants to parse it. Then we can inform potential users of the old way and switch the default later?
