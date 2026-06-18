From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: add updateScript
Date: Thu, 18 Jun 2026 01:32:38 +0000
Message-ID: <492436.rc3432462434@nixpkgs.nixlore.dev>
In-Reply-To: <492436.rc3406837734@nixpkgs.nixlore.dev>
References: <492436@nixpkgs.nixlore.dev> <492436.rc3406837734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492436#discussion_r3432462434
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/update.sh b/pkgs/by-name/au/authentik/update.sh
> @@ -0,0 +1,190 @@
> [...]
> +function getHash() {
> +  nix-build --keep-going --no-link -A "$@" 2>&1 \
> +    | tee /dev/stderr | rg -aor '$1' '\bgot:\s+(\S+)'
> +}
> +
> +# run all the required build processes in parallel
> +# copy the resulting stdout descriptors for reading later
> +[[ $proxyVendorHash != "$fake" ]] || {

> I hoped `shellcheck` would protect me from mistakes like this

Unlike `[` (which is just `test`), `[[` is syntax in the same way that `((` is syntax.
Unquoted variables in `[[` should not be a problem, and quoting in `[[` and `((` syntax is not necessary (and in the case of `((` even the `$` isn't required).
This is mostly a visual consistency thing.
I don't think there's a difference but to be sure I'd have to double check the man pages (which is why I personally dislike `[[` syntax, it doesn't adhere to the uniform quoting rules).
Either way since it's inside `[[` you shouldn't have to worry about user controlled input.
