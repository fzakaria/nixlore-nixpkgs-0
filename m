From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchurl: move netrcPhase invokation into build.sh and stringify `curlOpts` early
Date: Wed, 17 Dec 2025 16:20:55 +0000
Message-ID: <471172.rc2627714168@nixpkgs.nixlore.dev>
In-Reply-To: <471172.rc2627602020@nixpkgs.nixlore.dev>
References: <471172@nixpkgs.nixlore.dev> <471172.rc2627602020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471172#discussion_r2627714168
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

> Q1: do we really need this unset dance, or is it enough to simply do: `curlOpts="${curlOpts[*]}"`

Yes, we really need to unset a Bash array to be able to redefine it as a plain variable.

```console
$ foo=(a b)
$ declare -p foo
declare -a foo=([0]="a" [1]="b")
$ foo="${foo[*]}"
$ declare -p foo
declare -a foo=([0]="a b" [1]="b")
$ declare foo="${foo[*]}"
$ declare -p foo
declare -a foo=([0]="a b b" [1]="b")
```

(This reminds me that we probably should find another name for the temporary variable, as `$_` is a special variable for Bash.)

(Off-topic: We probably need to revert PR #470643 for similar reasons.)

A more simplistic solution would be converting the list to a string on the Nix side, but that changes the Nix evaluation semantics.
