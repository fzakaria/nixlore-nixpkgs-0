From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: add updateScript
Date: Mon, 15 Jun 2026 13:47:11 +0000
Message-ID: <492436.rc3413944129@nixpkgs.nixlore.dev>
In-Reply-To: <492436.rc3406837734@nixpkgs.nixlore.dev>
References: <492436@nixpkgs.nixlore.dev> <492436.rc3406837734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492436#discussion_r3413944129
X-GitHub-Login: B4dM4n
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

I hoped `shellcheck` would protect me from mistakes like this, but you are correct. This should be quoted, as the input is "user" controlled.
