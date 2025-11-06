From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencloud-desktop: fix client startup
Date: Thu, 06 Nov 2025 19:15:43 +0000
Message-ID: <456008.rc2500480886@nixpkgs.nixlore.dev>
In-Reply-To: <456008.patch.b9c22a91106e@nixpkgs.nixlore.dev>
References: <456008@nixpkgs.nixlore.dev> <456008.patch.b9c22a91106e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456008#discussion_r2500480886
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud-desktop/package.nix b/pkgs/by-name/op/opencloud-desktop/package.nix
> @@ -3,13 +3,31 @@
> [...]
>    versionCheckHook,
>    stdenv,
>  }:
> +let
> +  # See issue https://github.com/NixOS/nixpkgs/issues/455981
> +  # It was spotted upstream that ecm 6.19.0 caused this issue
> +  # Therefore we set ecm to 6.18.0 which makes opencloud open and work as expected
> +  ecm618 = kdePackages.extra-cmake-modules.overrideAttrs (old: rec {

FYI: `overrideAttrs` supports overlay-style extension functions. So you could avoid the `rec` by doing:


```suggestion
  ecm618 = kdePackages.extra-cmake-modules.overrideAttrs (finalAttrs: prevAttrs: {
```

(Then of course use `tag = "v${finalAttrs.version}"`)

While fixpoint args vs `rec` have subtle semantic differences, in this case it's mostly just a stylistic difference. So up to you.
