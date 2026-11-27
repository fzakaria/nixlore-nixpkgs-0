From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prosody: add updateScript
Date: Fri, 27 Nov 2026 13:15:11 +0000
Message-ID: <593979.rc4719838231@nixpkgs.nixlore.dev>
In-Reply-To: <593979.patch.17027347c4d8@nixpkgs.nixlore.dev>
References: <593979@nixpkgs.nixlore.dev> <593979.patch.17027347c4d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593979#discussion_r4719838231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prosody/update.sh b/pkgs/by-name/pr/prosody/update.sh
> @@ -0,0 +1,23 @@
> [...]
> +
> +set -euo pipefail
> +
> +oldVersion=$(nix-instantiate --eval -A prosody.version | tr -d '"')
> +version=$(curl -sSfL https://prosody.im/downloads/source/ \
> +  | grep -oP 'prosody-\K[0-9.]+(?=\.tar\.gz)' | sort -uV | tail -n1)
> +
> +# if there is no new prosody version, exit and do not update community modules

```suggestion
```
