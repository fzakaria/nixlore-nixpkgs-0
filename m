From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: only apply PIE by default when CGO is enabled
Date: Thu, 06 Nov 2025 16:03:33 +0000
Message-ID: <458867.rc2499653556@nixpkgs.nixlore.dev>
In-Reply-To: <458867.patch.4d1d61c75c70@nixpkgs.nixlore.dev>
References: <458867@nixpkgs.nixlore.dev> <458867.patch.4d1d61c75c70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458867#discussion_r2499653556
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -253,6 +253,9 @@ lib.extendMkDerivation {
>              if [ -f "$NIX_CC_FOR_TARGET/nix-support/dynamic-linker" ]; then
>                export GO_LDSO=$(cat $NIX_CC_FOR_TARGET/nix-support/dynamic-linker)
>              fi
> +            if [ "$CGO_ENABLED" = "0" ]; then
> +              export GOFLAGS="-buildmode=exe $GOFLAGS"

My mind tells me this is not `__structuredAttrs` safe.
