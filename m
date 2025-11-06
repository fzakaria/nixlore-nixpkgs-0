From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencloud-desktop: fix client startup
Date: Thu, 06 Nov 2025 19:55:52 +0000
Message-ID: <456008.rc2500613539@nixpkgs.nixlore.dev>
In-Reply-To: <456008.rc2500480886@nixpkgs.nixlore.dev>
References: <456008@nixpkgs.nixlore.dev> <456008.rc2500480886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456008#discussion_r2500613539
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

> v3 seems to fix this issue, [after v3] I was gonna remove this change since it wouldnt be needed anymore

That's great. I was assuming this was a temporary solution.

I only suggested overlay-style fixpoint extensions in case you weren't aware of them, not because I thought this would be long-lived code.
