From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: add updateScript
Date: Fri, 12 Jun 2026 23:58:56 +0000
Message-ID: <492436.rc3406837734@nixpkgs.nixlore.dev>
In-Reply-To: <492436.patch.b555e11d5a05@nixpkgs.nixlore.dev>
References: <492436@nixpkgs.nixlore.dev> <492436.patch.b555e11d5a05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492436#discussion_r3406837734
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

nit: having both quoted and unquoted variables is confusing and I'm even second guessing myself now, is there a difference between the left and right hand sides of these expressions?
