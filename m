From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushellPlugins.*: automatically patch dependencies to support current nushell version
Date: Tue, 09 Sep 2025 00:55:49 +0000
Message-ID: <441173.rc2331699617@nixpkgs.nixlore.dev>
In-Reply-To: <441173.rc2330041129@nixpkgs.nixlore.dev>
References: <441173@nixpkgs.nixlore.dev> <441173.rc2330041129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441173#discussion_r2331699617
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
> @@ -22,25 +24,154 @@ lib.makeScope newScope (
> [...]
> -              '';
> -          }
> -        );
> +              {
> +
> +                cargoDeps = rustPlatform.fetchCargoVendor ({
> +                  inherit (prev) src;
> +                  name = "${prev.pname}-${prev.version}";

prev.name is not available for some reason.

```
error: attribute 'name' missing
       at /nix/store/i2srmbli3vkrh11g5islzy5zzm1hxybs-source/pkgs/shells/nushell/plugins/default.nix:27:36:
           26|               (rustPlatform.fetchCargoVendor ({
           27|                 inherit (prev) src name;
             |                                    ^
           28|                 hash = prev.cargoHash;
```
