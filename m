From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Wed, 21 Jan 2026 09:32:58 +0000
Message-ID: <481927.rc2711717624@nixpkgs.nixlore.dev>
In-Reply-To: <481927.patch.a8c7c8e1be7a@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.patch.a8c7c8e1be7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2711717624
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfding/update.sh b/pkgs/by-name/pd/pdfding/update.sh
> @@ -0,0 +1,63 @@
> [...]
> +# get relative path from /nix/store to the script
> +if [[ "$0" == /nix/store/* ]]; then
> +  # get the path after the hash "pkgs/by-name/pdfding"
> +  SCRIPT_PATH="${0#/nix/store/*/}"
> +  PACKAGE_DIR="$ROOT_DIR/$(dirname "$SCRIPT_PATH")"
> +else
> +  PACKAGE_DIR="$(realpath "$(dirname "$0")")"
> +fi

Not sure we need all of this. Wouldn't this be enough?

```bash
ROOT_DIR="$PWD"
SCRIPT_PATH="$(dirname "${BASH_SOURCE[0]}")"
PACKAGE_DIR="$ROOT_DIR/$SCRIPT_PATH"
```

We could even assume that the package directory is the same as the script, since that's truly the case.
