From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.shiboken6-generator: add hook
Date: Fri, 28 Aug 2026 08:55:59 +0000
Message-ID: <556388.rc3879280729@nixpkgs.nixlore.dev>
In-Reply-To: <556388.rc3865824263@nixpkgs.nixlore.dev>
References: <556388@nixpkgs.nixlore.dev> <556388.rc3865824263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556388#discussion_r3879280729
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
> @@ -78,6 +78,7 @@ let
>    # FIXME(later): this is wrong for cross, some of these things really need to go into nativeBuildInputs,
>    # but cross is currently very broken anyway, so we can figure this out later.
>    deps = map (dep: self.${dep}) filteredDepNames;
> +  pyDeps = builtins.filter (dep: dep != null) (builtins.map (dep: dep.python or null) deps);

Fixed, after some discussions with @llakala.
