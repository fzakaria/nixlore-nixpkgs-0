From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] go_1_27: 1.27rc3 -> 1.27.0
Date: Thu, 03 Sep 2026 22:21:40 +0000
Message-ID: <556082.rc3929214694@nixpkgs.nixlore.dev>
In-Reply-To: <556082.rc3853108947@nixpkgs.nixlore.dev>
References: <556082@nixpkgs.nixlore.dev> <556082.rc3853108947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556082#discussion_r3929214694
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7311,8 +7311,8 @@ with pkgs;
>    go = go_1_26;
>    buildGoModule = buildGo126Module;
>  
> -  go_latest = go_1_26;
> -  buildGoLatestModule = buildGo126Module;
> +  go_latest = go_1_27;
> +  buildGoLatestModule = buildGo127Module;

This is documented as disallowed:
> For the stable release, we recognize that (1) removing a Go version, or updating the go_latest or go packages to a new Go minor release, would be a breaking change, and (2) some packages will need backports (e.g. for security reasons) that require the latest Go version. Therefore, on the stable release, new Go versions will be backported to the release-2x.xx branch, but the old versions will remain, and go, buildGoModule, go_latest, and buildGoLatestModule **will remain unchanged.**

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/README.md
thus, this is not suitable for backport. the second commit here needs to be dropped.
