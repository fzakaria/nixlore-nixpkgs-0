From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchurl: move netrcPhase invokation into build.sh and stringify `curlOpts` early
Date: Wed, 17 Dec 2025 15:50:24 +0000
Message-ID: <471172.rc2627602020@nixpkgs.nixlore.dev>
In-Reply-To: <471172.patch.04419e1b9620@nixpkgs.nixlore.dev>
References: <471172@nixpkgs.nixlore.dev> <471172.patch.04419e1b9620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471172#discussion_r2627602020
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
> @@ -1,6 +1,13 @@
>  source "$NIX_ATTRS_SH_FILE"
>  source $mirrorsFile
>  
> +if [[ "$(declare -p curlOpts 2&>/dev/null || true)" =~ ^"declare -a" ]]; then
> +    _="${curlOpts[*]}"
> +    unset curlOpts
> +    curlOpts=$_
> +    unset _

Q1: do we really need this `unset` dance, or is it enough to simply do:

```suggestion
    curlOpts="${curlOpts[*]}"
```

Q2: if we do that, do we even need the `declare -p` check, or can we simplify to shadowing `curlOpts` unconditionally?

---

Nit: this should really have a comment justifying why we're re-defining `curlOpts`. Something along the lines of:

> Normalize `curlOpts` as a string; if defined as a list (deprecated), it would be a bash array.
