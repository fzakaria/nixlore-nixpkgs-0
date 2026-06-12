From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: add updateScript
Date: Fri, 12 Jun 2026 23:57:54 +0000
Message-ID: <492436.rc3406834785@nixpkgs.nixlore.dev>
In-Reply-To: <492436.patch.b555e11d5a05@nixpkgs.nixlore.dev>
References: <492436@nixpkgs.nixlore.dev> <492436.patch.b555e11d5a05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492436#discussion_r3406834785
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/update.sh b/pkgs/by-name/au/authentik/update.sh
> @@ -0,0 +1,190 @@
> [...]
> +}
> +
> +writeJson
> +
> +# second, build the dependencies (may succeed)
> +function getHash() {
> +  nix-build --keep-going --no-link -A "$@" 2>&1 \
> +    | tee /dev/stderr | rg -aor '$1' '\bgot:\s+(\S+)'

nit: this is the only use of *rg* in the entire script, and the use case is technically also covered by *jq* (`jq -rR 'capture("\\bgot:\\s+(?<hash>\\S+)").hash'`)
