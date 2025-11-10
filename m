From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove in-tree usages of nixpkgs.config.allowUnfree
Date: Mon, 10 Nov 2025 15:54:09 +0000
Message-ID: <460384.rc2511103446@nixpkgs.nixlore.dev>
In-Reply-To: <460384.patch.cf5454966038@nixpkgs.nixlore.dev>
References: <460384@nixpkgs.nixlore.dev> <460384.patch.cf5454966038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460384#discussion_r2511103446
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/quake3.nix b/nixos/tests/quake3.nix
> @@ -7,26 +7,13 @@ let
> [...]
> -    let
> -      allowPackageNames = [
> -        "quake3-demodata"
> -        "quake3-pointrelease"
> -      ];
> -      allowLicenses = [ lib.licenses.unfreeRedistributable ];
> -    in
> -    lib.elem pkg.pname allowPackageNames && lib.elem (pkg.meta.license or null) allowLicenses;

Unfree redistributable is generally fine, but that is a nuance we should probably fix elsewhere.
