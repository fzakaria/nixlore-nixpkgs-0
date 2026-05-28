From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fonttools: 4.61.1 -> 4.63.0
Date: Thu, 28 May 2026 10:02:16 +0000
Message-ID: <524954.rc3316958476@nixpkgs.nixlore.dev>
In-Reply-To: <524954.patch.b84bd317d020@nixpkgs.nixlore.dev>
References: <524954@nixpkgs.nixlore.dev> <524954.patch.b84bd317d020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524954#discussion_r3316958476
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fonttools/default.nix b/pkgs/development/python-modules/fonttools/default.nix
> @@ -59,13 +60,14 @@ buildPythonPackage rec {
>          plot = [ matplotlib ];
>          symfont = [ sympy ];
>          type1 = lib.optional stdenv.hostPlatform.isDarwin xattr;
> -        pathops = lib.optional (lib.meta.availableOn stdenv.hostPlatform skia-pathops) skia-pathops;

I agree with this change since the workaround we used previously to prevent skia-pathops being pulled in on big endian (?) does seem to hacky…

The question is how else to work around it though. Can we prevent the extra being pulled in during the built of fonttools (e.g. for testing)?
