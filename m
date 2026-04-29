From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv/check-meta: various performance cleanups
Date: Wed, 29 Apr 2026 12:52:13 +0000
Message-ID: <514492.rc3161104882@nixpkgs.nixlore.dev>
In-Reply-To: <514492.rc3160285489@nixpkgs.nixlore.dev>
References: <514492@nixpkgs.nixlore.dev> <514492.rc3160285489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514492#discussion_r3161104882
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -122,7 +122,13 @@ let
> [...]
>    isMarkedBroken = attrs: attrs.meta.broken or false;
>  
> -  hasUnsupportedPlatform = pkg: !(availableOn hostPlatform pkg);
> +  hasUnsupportedPlatform =
> +    let
> +      # of course this saves a function call, but availableOn is smart and sets
> +      # up some logic when only the platform is passed
> +      availableOnHost = availableOn hostPlatform;

Yeah, after the previous change, it makes even less sense.
