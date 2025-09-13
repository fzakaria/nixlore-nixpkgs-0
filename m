From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: extract $phases definition and add printPhases function
Date: Sat, 13 Sep 2025 14:15:46 +0000
Message-ID: <441897.rc2346714096@nixpkgs.nixlore.dev>
In-Reply-To: <441897.rc2343911652@nixpkgs.nixlore.dev>
References: <441897@nixpkgs.nixlore.dev> <441897.rc2343911652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441897#discussion_r2346714096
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

Yes early return pattern — I did want to emphasize that the opening condition is a guard against the entire body of the function. I'm not super particular about it though. Minimal code change is also valuable.
