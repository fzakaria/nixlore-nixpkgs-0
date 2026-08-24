From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Mon, 24 Aug 2026 21:21:35 +0000
Message-ID: <552662.rc3847575374@nixpkgs.nixlore.dev>
In-Reply-To: <552662.patch.0951abd8d2c4@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev> <552662.patch.0951abd8d2c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#discussion_r3847575374
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
> @@ -125,28 +125,43 @@ tryHashedMirrors() {
> [...]
> 
> -            for url3 in $mirrors; do
> -                resolvedUrls+=("$url3$fileName");
> -            done
> +        # Try to get appropriate mirrors via the sourced mirrorsListFile
> +        local urlAfterMirrorPrefix="${url:9}"
> +        local site filePath
> +        read -r site filePath < <(echo "${urlAfterMirrorPrefix/\// }")

```suggestion
        read -r site filePath <<< "${urlAfterMirrorPrefix/\// }"
```
Not 100% sure if `<<<` would work here, but if it does it's a better alternative.
The process substitution (`<( )`) would silence any error in the subshell.

For more control:
```suggestion
        if ! [[ "$urlAfterMirrorPrefix" =~ ^([^/ ]+)[/]([^ ]+)$ ]]; then
          echo "ERROR: fetchurl: $name: Illegal mirror:// URL format: $url" >&2
          exit 1
        fi
        site="${BASH_REMATCH[1]}"
        filePath="${BASH_REMATCH[2]}"
```
(You can adjust the error message format as you wish.)
