From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] lib.strings: small performance cleanups
Date: Wed, 24 Jun 2026 20:46:19 +0000
Message-ID: <519085.rc3470182961@nixpkgs.nixlore.dev>
In-Reply-To: <519085.patch.ff92c9d15a51@nixpkgs.nixlore.dev>
References: <519085@nixpkgs.nixlore.dev> <519085.patch.ff92c9d15a51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519085#discussion_r3470182961
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -2220,11 +2230,7 @@ rec {
> [...]
>      :::
>    */
> -  cmakeFeature =
> -    feature: value:
> -    assert (lib.isString feature);
> -    assert (lib.isString value);
> -    cmakeOptionType "string" feature value;
> +  cmakeFeature = feature: value: cmakeOptionType "string" feature value;

Nit: Could be eta‐reduced?
