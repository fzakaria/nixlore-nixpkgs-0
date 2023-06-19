From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: rebuild less derivations on nixpkgs/config hash changes.
Date: Mon, 19 Jun 2023 14:02:39 +0000
Message-ID: <238557.rc1234111408@nixpkgs.nixlore.dev>
In-Reply-To: <238557.patch.930af89577aa@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev> <238557.patch.930af89577aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557#discussion_r1234111408
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-version.sh b/nixos/modules/installer/tools/nixos-version.sh
> @@ -7,25 +7,25 @@ case "$1" in
>      exit 1
>      ;;
>    --hash|--revision)
> -    if ! [[ @revision@ =~ ^[0-9a-f]+$ ]]; then
> +    revision="$(jq --raw-output 'if .nixpkgsRevision != null then .nixpkgsRevision else "null" end' < /run/current-system/nixos-version.json)"

FYI this can be more succinctly represented as:
```suggestion
    revision="$(jq --raw-output '.nixpkgsRevision // null' < /run/current-system/nixos-version.json)"
```
```
$ jq '.lol // null' < test.json
1
$ jq '.asdf // null' < test.json
null
$ cat test.json
{"lol":1}
```
