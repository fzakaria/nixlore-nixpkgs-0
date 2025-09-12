From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: extract $phases definition and add printPhases function
Date: Fri, 12 Sep 2025 13:58:26 +0000
Message-ID: <441897.rc2344349186@nixpkgs.nixlore.dev>
In-Reply-To: <441897.rc2343911652@nixpkgs.nixlore.dev>
References: <441897@nixpkgs.nixlore.dev> <441897.rc2343911652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441897#discussion_r2344349186
X-GitHub-Login: dwt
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

That seems identical, yet slightly longer. Could you give me a hint why this is better? Do you want to emphasize under which conditions this code does nothing? (Early Return Pattern)

My approach has been to do as minimal a code change to the existing code as possible, to make it obvious that it still does the same thing as before.
