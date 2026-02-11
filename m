From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-source: init
Date: Wed, 11 Feb 2026 02:54:36 +0000
Message-ID: <482877.rc2791188890@nixpkgs.nixlore.dev>
In-Reply-To: <482877.patch.33c711cb9545@nixpkgs.nixlore.dev>
References: <482877@nixpkgs.nixlore.dev> <482877.patch.33c711cb9545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482877#discussion_r2791188890
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/source/default.nix b/pkgs/development/compilers/dart/source/default.nix
> @@ -0,0 +1,257 @@
> [...]
> +    rg --no-ignore -l 'google-analytics\.com' . \
> +      | rg -v "\.map\$" \
> +      | xargs --no-run-if-empty -t -n 1 -P "$JOBS_COUNT" \
> +        sed --in-place --regexp-extended 's|([^/]+\.)?google-analytics\.com|0\.0\.0\.0|g'
> +    rg --no-ignore -l 'UA-[0-9]+-[0-9]+' . \
> +      | xargs --no-run-if-empty -t -n 1 -P "$JOBS_COUNT" \
> +        sed --in-place --regexp-extended 's|UA-[0-9]+-[0-9]+|UA-2137-0|g'
> +    ${lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''

```suggestion
  '' + lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
```
