From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchurl: move netrcPhase invokation into build.sh and stringify `curlOpts` early
Date: Thu, 18 Dec 2025 01:03:12 +0000
Message-ID: <471172.rc2629131034@nixpkgs.nixlore.dev>
In-Reply-To: <471172.rc2627602020@nixpkgs.nixlore.dev>
References: <471172@nixpkgs.nixlore.dev> <471172.rc2627602020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471172#discussion_r2629131034
X-GitHub-Login: ShamrockLee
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

> > (Off-topic: We probably need to revert PR #470643 for similar reasons.)
> 
> There's probably enough related cleanup to be done that a revert could be incorporated into a cleanup+fix PR?
> 
> Are you able to tackle that? You seem to have an idea of how to approach it.

Here it is:
- #471851
