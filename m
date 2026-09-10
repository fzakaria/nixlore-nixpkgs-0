From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winboat: unpin buildGo125Module
Date: Thu, 10 Sep 2026 16:06:01 +0000
Message-ID: <507647.rc3981070385@nixpkgs.nixlore.dev>
In-Reply-To: <507647.rc3935312122@nixpkgs.nixlore.dev>
References: <507647@nixpkgs.nixlore.dev> <507647.rc3935312122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507647#discussion_r3981070385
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

Should we not fix that in go itself and disable cgo there?
