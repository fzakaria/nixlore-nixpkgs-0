From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk2: set meta.problems
Date: Thu, 13 Aug 2026 23:16:13 +0000
Message-ID: <523738.rc3779806128@nixpkgs.nixlore.dev>
In-Reply-To: <523738.patch.c34072b2406b@nixpkgs.nixlore.dev>
References: <523738@nixpkgs.nixlore.dev> <523738.patch.c34072b2406b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523738#discussion_r3779806128
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtk2/package.nix b/pkgs/by-name/gt/gtk2/package.nix
> @@ -162,6 +162,10 @@ stdenv.mkDerivation (finalAttrs: {
>        proprietary software with GTK without any license fees or royalties.
>      '';
>      changelog = "https://gitlab.gnome.org/GNOME/gtk/-/raw/${finalAttrs.version}/NEWS";
> +    problems.removal.message = ''

CI enforces that "normal" packages do not have a dependency on packages marked for removal. This is important, because it prevents marking a package for removal without addressing the knock-on effect for reverse dependencies.

In order to merge this, we will need to add a `problems.removal` to every package that depends on `gtk2` (and anything that depends on _them_).

Alternatively, in some cases it may be possible for packages to drop their dependency on `gtk2`.
