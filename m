From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove remaining 'with [a-zA-Z]*lib;' from pkgs
Date: Wed, 07 Jan 2026 01:45:41 +0000
Message-ID: <473062.rc2666800860@nixpkgs.nixlore.dev>
In-Reply-To: <473062.rc2653754008@nixpkgs.nixlore.dev>
References: <473062@nixpkgs.nixlore.dev> <473062.rc2653754008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473062#discussion_r2666800860
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonic-pi/update.sh b/pkgs/by-name/so/sonic-pi/update.sh
> @@ -14,7 +14,7 @@ nixeval() {
>  }
>  
>  vendorhash() {
> -    (nix --extra-experimental-features nix-command build --impure --argstr nixpkgs "$nixpkgs" --argstr attr "$1" --expr '{ nixpkgs, attr }: let pkgs = import nixpkgs {}; in with pkgs.lib; (getAttrFromPath (splitString "." attr) pkgs).overrideAttrs (attrs: { outputHash = fakeHash; })' --no-link 2>&1 >/dev/null | tail -n3 | grep -F got: | cut -d: -f2- | stripwhitespace) 2>/dev/null || true
> +    (nix --extra-experimental-features nix-command build --impure --argstr nixpkgs "$nixpkgs" --argstr attr "$1" --expr '{ nixpkgs, attr }: let pkgs = import nixpkgs {}; in pkgs.lib.getAttrFromPath (pkgs.lib.splitString "." attr) pkgs).overrideAttrs (attrs: { outputHash = fakeHash; }' --no-link 2>&1 >/dev/null | tail -n3 | grep -F got: | cut -d: -f2- | stripwhitespace) 2>/dev/null || true

Not an excuse but it didn't help that `>/dev/null` and `|| true` are part of this one-liner. :-|

I think the last version I pushed should cover it. I tested by copy-pasting the `nix ... --no-link` command, replacing `$nixpkgs` and `$1` with `$(pwd)` and `sonic-pi`, and running it on a Linux machine. It didn't fail with a syntax error.

Let's hope I haven't screwed up the third time!
