From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winboat: unpin buildGo125Module
Date: Fri, 04 Sep 2026 15:08:02 +0000
Message-ID: <507647.rc3935312122@nixpkgs.nixlore.dev>
In-Reply-To: <507647.patch.aef897c4c8b9@nixpkgs.nixlore.dev>
References: <507647@nixpkgs.nixlore.dev> <507647.patch.aef897c4c8b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507647#discussion_r3935312122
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

Do we recompile a go without cgo here? Why?

To disable CGO we usually disable it in the package itself only.
