From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: extract $phases definition and add printPhases function
Date: Fri, 12 Sep 2025 11:28:02 +0000
Message-ID: <441897.rc2343911652@nixpkgs.nixlore.dev>
In-Reply-To: <441897.patch.1257f7b727f5@nixpkgs.nixlore.dev>
References: <441897@nixpkgs.nixlore.dev> <441897.patch.1257f7b727f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441897#discussion_r2343911652
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1760,6 +1760,24 @@ runPhase() {
>      fi
>  }
>  
> +definePhases() {
> +    # only defines phases if it is not already defined
> +    if [ -z "${phases[*]:-}" ]; then
> +        phases="${prePhases[*]:-} unpackPhase patchPhase ${preConfigurePhases[*]:-} \

```suggestion
    if [ -n "${phases[*]:-}" ]; then
        return
    fi
    phases="${prePhases[*]:-} unpackPhase patchPhase ${preConfigurePhases[*]:-} \
```
