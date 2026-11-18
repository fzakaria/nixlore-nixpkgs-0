From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmenu: do not use makeFlagsArray
Date: Wed, 18 Nov 2026 20:09:48 +0000
Message-ID: <590035.rc4620103052@nixpkgs.nixlore.dev>
In-Reply-To: <590035.patch.c20c7f9e5048@nixpkgs.nixlore.dev>
References: <590035@nixpkgs.nixlore.dev> <590035.patch.c20c7f9e5048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590035#discussion_r4620103052
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmenu/package.nix b/pkgs/by-name/dm/dmenu/package.nix
> @@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>  
>    preConfigure = ''
> -    makeFlagsArray+=(

I don't think this works here. makeFlags is meant to be an attr under `mkDerivation`, while makeFlagsArray goes under preConfigure:

https://nixos.org/manual/nixpkgs/stable/#var-stdenv-makeFlags
