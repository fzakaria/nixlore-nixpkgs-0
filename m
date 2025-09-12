From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: extract $phases definition and add printPhases function
Date: Fri, 12 Sep 2025 18:02:03 +0000
Message-ID: <441897.rc2345059940@nixpkgs.nixlore.dev>
In-Reply-To: <441897.patch.1257f7b727f5@nixpkgs.nixlore.dev>
References: <441897@nixpkgs.nixlore.dev> <441897.patch.1257f7b727f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441897#discussion_r2345059940
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1760,6 +1760,24 @@ runPhase() {
> [...]
> +
> +printPhases() {
> +    definePhases
> +    # one phase per line, to make it easy to consume with tools like xargs
> +    # explicitly uses the same splitting as genericBuild
> +    for p in ${phases[*]}; do
> +        printf '%s\n' "$p"
> +    done

Should `p` be a `local`?

```suggestion
    local p
    for p in ${phases[*]}; do
        printf '%s\n' "$p"
    done
```
