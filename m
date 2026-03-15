From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] chromium: Disable strictflexarrays1 hardening
Date: Sun, 15 Mar 2026 07:55:40 +0000
Message-ID: <500004.rc2936409272@nixpkgs.nixlore.dev>
In-Reply-To: <500004.rc2936358010@nixpkgs.nixlore.dev>
References: <500004@nixpkgs.nixlore.dev> <500004.rc2936358010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500004#discussion_r2936409272
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -758,6 +758,10 @@ let
>          ${ungoogler}/utils/domain_substitution.py apply -r ${ungoogler}/domain_regex.list -f ${ungoogler}/domain_substitution.list -c ./ungoogled-domsubcache.tar.gz .
>        '';
>  
> +    # Sadly, Chromium is not even -fstrict-flex-array=1 clean
> +    # See https://github.com/NixOS/nixpkgs/issues/499982#issuecomment-4062355720
> +    hardeningDisable = [ "strictflexarrays1" ];
> +

After reading this a bit more, this seems to be an ABI-relevant structure and there are some additional dependencies and checks on this struct such that just changing it to `char name[];` wouldn't work. This is strongly in favor of `hardeningDisable`.
