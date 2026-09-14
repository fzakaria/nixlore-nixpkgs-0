From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winboat: unpin buildGo125Module
Date: Mon, 14 Sep 2026 10:46:16 +0000
Message-ID: <507647.rc4004378843@nixpkgs.nixlore.dev>
In-Reply-To: <507647.rc3935312122@nixpkgs.nixlore.dev>
References: <507647@nixpkgs.nixlore.dev> <507647.rc3935312122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507647#discussion_r4004378843
X-GitHub-Login: SuperSandro2000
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

The only other mention of the error I could find is https://github.com/NixOS/nixpkgs/issues/503112 https://github.com/NixOS/nixpkgs/pull/503185 ...
