From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkspiffs-presets: move env variable into env for structuredAttrs
Date: Mon, 06 Jul 2026 15:19:56 +0000
Message-ID: <524044.rc3530020015@nixpkgs.nixlore.dev>
In-Reply-To: <524044.patch.4486008624f4@nixpkgs.nixlore.dev>
References: <524044@nixpkgs.nixlore.dev> <524044.patch.4486008624f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524044#discussion_r3530020015
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkspiffs/presets.nix b/pkgs/by-name/mk/mkspiffs/presets.nix
> @@ -7,8 +7,10 @@ lib.mapAttrs
>      name:
>      { CPPFLAGS }:
>      mkspiffs.overrideAttrs {
> -      inherit CPPFLAGS;
> -      BUILD_CONFIG_NAME = "-${name}";
> +      env = {
> +        inherit CPPFLAGS;

Probably need to `toString` this if we want to allow the input `CPPFLAGS` to be a list.
Also, this is currently not an issue, but the entire base `env` will be clobbered, maybe we need a nicer merge here to future-proof it.
