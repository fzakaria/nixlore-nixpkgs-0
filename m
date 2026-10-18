From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimsort: 1.14.1 -> 1.17.1, add twstagg as maintainer, drop patches for upstream env hooks
Date: Sun, 18 Oct 2026 06:57:55 +0000
Message-ID: <574912.rc4306087600@nixpkgs.nixlore.dev>
In-Reply-To: <574912.patch.39fc598c3fb4@nixpkgs.nixlore.dev>
References: <574912@nixpkgs.nixlore.dev> <574912.patch.39fc598c3fb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574912#discussion_r4306087600
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rimsort/package.nix b/pkgs/by-name/ri/rimsort/package.nix
> @@ -185,6 +182,8 @@ stdenv.mkDerivation (finalAttrs: {
>        --chdir $out/lib/rimsort \
>        --prefix PYTHONPATH : "$PYTHONPATH" \
>        --set RIMSORT_DISABLE_UPDATER 1 \
> +      --set RIMSORT_LAUNCH_PREFIX ${rimsort-launch}/bin/rimsort-launch \

I don't see what the wrapper script adds over just 

```suggestion
      --set RIMSORT_LAUNCH_PREFIX ${steam-run}/bin/steam-run \
```
