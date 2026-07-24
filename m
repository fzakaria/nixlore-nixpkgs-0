From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dms-greeter: init at 1.6.0
Date: Fri, 24 Jul 2026 12:54:26 +0000
Message-ID: <545231.rc3645438392@nixpkgs.nixlore.dev>
In-Reply-To: <545231.r4773315271@nixpkgs.nixlore.dev>
References: <545231@nixpkgs.nixlore.dev> <545231.r4773315271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545231#discussion_r3645438392
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dms-greeter/update.sh b/pkgs/by-name/dm/dms-greeter/update.sh
> @@ -0,0 +1,143 @@
> [...]
> +echo "Computing vendorHash for dms-greeter..."
> +
> +# Find the nixpkgs root relative to this script
> +NIXPKGS_ROOT=$(cd "$SCRIPT_DIR/../../../.." &> /dev/null && pwd)
> +
> +# Run nix-build with overridden outputHash to force it to fail and print the correct hash
> +# We use the updated info.json source automatically since it's already written
> +vendorHash=$((nix-build --no-out-link -E "with import \"$NIXPKGS_ROOT\" {}; dms-greeter.goModules.overrideAttrs (_: { outputHash = \"\"; outputHashAlgo = \"sha256\"; })" 2>&1 || true) | awk '/got:/{print $2}')

The vendorHash computation uses arithmetic expansion (`$(( ... ))`) instead of command substitution (`$( ... )`), so with `set -u` this will fail before running `nix-build`. Also, setting `outputHash = ""` may prevent the fixed-output derivation mismatch output you want to parse; using a standard fake SRI hash is more reliable.
