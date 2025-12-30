From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove remaining 'with [a-zA-Z]*lib;' from pkgs
Date: Tue, 30 Dec 2025 01:47:36 +0000
Message-ID: <473062.rc2652056728@nixpkgs.nixlore.dev>
In-Reply-To: <473062.patch.c539fa85e319@nixpkgs.nixlore.dev>
References: <473062@nixpkgs.nixlore.dev> <473062.patch.c539fa85e319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473062#discussion_r2652056728
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonic-pi/update.sh b/pkgs/by-name/so/sonic-pi/update.sh
> @@ -14,7 +14,7 @@ nixeval() {
>  }
>  
>  vendorhash() {
> -    (nix --extra-experimental-features nix-command build --impure --argstr nixpkgs "$nixpkgs" --argstr attr "$1" --expr '{ nixpkgs, attr }: let pkgs = import nixpkgs {}; in with pkgs.lib; (getAttrFromPath (splitString "." attr) pkgs).overrideAttrs (attrs: { outputHash = fakeHash; })' --no-link 2>&1 >/dev/null | tail -n3 | grep -F got: | cut -d: -f2- | stripwhitespace) 2>/dev/null || true
> +    (nix --extra-experimental-features nix-command build --impure --argstr nixpkgs "$nixpkgs" --argstr attr "$1" --expr '{ nixpkgs, attr }: let pkgs = import nixpkgs {}; in lib.getAttrFromPath (lib.splitString "." attr) pkgs).overrideAttrs (attrs: { outputHash = fakeHash; }' --no-link 2>&1 >/dev/null | tail -n3 | grep -F got: | cut -d: -f2- | stripwhitespace) 2>/dev/null || true

`lib` doesn't exist in this context, and the parenthesis are necessary.
