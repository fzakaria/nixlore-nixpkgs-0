From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winboat: unpin buildGo125Module
Date: Thu, 10 Sep 2026 16:08:55 +0000
Message-ID: <507647.rc3981098268@nixpkgs.nixlore.dev>
In-Reply-To: <507647.rc3935312122@nixpkgs.nixlore.dev>
References: <507647@nixpkgs.nixlore.dev> <507647.rc3935312122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507647#discussion_r3981098268
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winboat/guest-server.nix b/pkgs/by-name/wi/winboat/guest-server.nix
> @@ -1,10 +1,18 @@
> [...]
>    winboat,
>  }:
>  
> -buildGo125Module {
> +let
> +  go = buildPackages.go.overrideAttrs (previousAttrs: {
> +    env = previousAttrs.env // {
> +      CGO_ENABLED = 0;

probably would be better. do you know what the relevant failure path is? the reason i didn't was that i couldn't find any upstream reports of cgo being broken on mingw and such, and im not confident enough in the go toolchain to call that an upstream bug. if you're more familiar with the conditions here, it would probably be better to either fix the root cause or disable cgo on those platforms.
