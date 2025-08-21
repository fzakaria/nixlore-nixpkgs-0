From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] various: move to by-name
Date: Thu, 21 Aug 2025 14:23:35 +0000
Message-ID: <435514.rc2291237040@nixpkgs.nixlore.dev>
In-Reply-To: <435514.rc2291068936@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev> <435514.rc2291068936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514#discussion_r2291237040
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epkowa/package.nix b/pkgs/by-name/ep/epkowa/package.nix
> @@ -474,7 +474,7 @@ in
>  let
>    fwdir = symlinkJoin {
>      name = "esci-firmware-dir";
> -    paths = lib.mapAttrsToList (name: value: value + /share/esci) plugins;
> +    paths = lib.mapAttrsToList (name: value: value + "/share/esci") plugins;

It would have triggerd if i did not apply the change:

https://github.com/NixOS/nixpkgs/actions/runs/17121782476/job/48564167121#step:6:182
