From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Thu, 23 Oct 2025 14:24:59 +0000
Message-ID: <444225.rc2455335216@nixpkgs.nixlore.dev>
In-Reply-To: <444225.rc2455049178@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev> <444225.rc2455049178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225#discussion_r2455335216
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlfmt/default.nix b/pkgs/development/python-modules/sqlfmt/default.nix
> @@ -68,8 +68,14 @@ buildPythonPackage rec {
>    ++ lib.flatten (builtins.attrValues optional-dependencies);
>    versionCheckProgramArg = "--version";
>  
> +  preCheck = ''
> +    export PATH="$PATH:$out/bin";
> +  '';
> +

@onnimonni, Gaétan is correct

> While it supports all four main platforms, build capacity if very limited (not suited) for this PR.

What you're seeing [above from me](https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3434805645) is probably quite misleading.

In general, it is NOT a great idea to try to use GHA for PRs with nix closure of this size. I've been working with Defelo to try to iron out some level of support for ping-ponging local caching up to GHA to allow you to build some fraction of the packages locally and some other fraction in GHA and slowly ratchet your way up to reviewing PRs with large closures like this one. See https://github.com/Defelo/nixpkgs-review-gha/issues/49#issuecomment-3434859964 , but note that isn't merged yet.

To replicate what I've done, you'd have to fork https://github.com/Defelo/nixpkgs-review-gha , add a git env var,
https://github.com/Defelo/nixpkgs-review-gha/pull/65#discussion_r2452164799
build up a cache (for now you could reuse mine, but you won't be able to push to it) and then run a command like the following

gh workflow run via local fork of Defelo/nixpkgs-review-gha `push-lltwvsmxsrsm` branch
```
gh workflow run review.yml \
  --ref push-lltwvsmxsrsm \
  -f pr=445695 \
  -f x86_64-linux=false \
  -f aarch64-linux=true \
  -f x86_64-darwin=no \
  -f aarch64-darwin=no \
  -f push-to-cache=true \
  -f post-result=true \
  -f on-success=nothing \
  -f extra-args="-P calibre -P unbook -P python3Packages.wacz -P py-wacz -P python3Packages.svgdigitizer -P skytemple"
```
As you can see, this probably isn't ready for "primetime" yet ;).
Hopefully this description will avoid confusing anyone else as well.
However, if this becomes a bit smoother in the future, it might be able to become part of a helpful pattern.
