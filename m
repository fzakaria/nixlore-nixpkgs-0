From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove in-tree usages of nixpkgs.config.allowUnfree
Date: Mon, 10 Nov 2025 16:00:19 +0000
Message-ID: <460384.rc2511128011@nixpkgs.nixlore.dev>
In-Reply-To: <460384.rc2511103446@nixpkgs.nixlore.dev>
References: <460384@nixpkgs.nixlore.dev> <460384.rc2511103446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460384#discussion_r2511128011
X-GitHub-Login: leona-ya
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

We could leave this, but it feels a weird place to implicitly have the "should hydra build unfree redistributable software" discussion solved when a tests include that. If we want to reintroduce unfreeRedistributable here, we could also build mongodb e.g. for `nixosTests.unifi`
