From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sing-box: support immutable /etc
Date: Wed, 23 Sep 2026 06:26:11 +0000
Message-ID: <540786.rc4079631348@nixpkgs.nixlore.dev>
In-Reply-To: <540786.rc4068136111@nixpkgs.nixlore.dev>
References: <540786@nixpkgs.nixlore.dev> <540786.rc4068136111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540786#discussion_r4079631348
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sing-box.nix b/nixos/modules/services/networking/sing-box.nix
> @@ -50,7 +51,7 @@ in
>        serviceConfig = {
>          User = "sing-box";
>          Group = "sing-box";
> -        ConfigurationDirectory = "sing-box";
> +        ConfigurationDirectory = lib.mkIf (!immutableEtc) "sing-box";

Systemd would try to create this directory and blocked by immutable FS. See https://github.com/NixOS/nixpkgs/pull/506939#issuecomment-4849943231
