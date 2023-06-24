From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: rebuild less derivations on nixpkgs/config hash changes.
Date: Sat, 24 Jun 2023 19:30:32 +0000
Message-ID: <238557.rc1240926102@nixpkgs.nixlore.dev>
In-Reply-To: <238557.rc1235608559@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev> <238557.rc1235608559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557#discussion_r1240926102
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

I pushed a new version addressing these concerns. The new behaviour is behind an option now (`system.installerTools.nixos-version.selfContained`), which defaults to `true`, giving the old behaviour. In that case we substitute the store path of the JSON file directly into the `nixos-version` script (hence why it's "self-contained").

When setting this to false, `nixos-version` looks at `/run/current-system/nixos-version.json` instead, and so won't be changing with every change to the nixpkgs or config revision hashes. This behaviour must be explicitly enabled for now.

I'm open to suggestions for the names, if you think something else would be more suitable. I also wonder whether we'd at some point want to switch this default, or not.
