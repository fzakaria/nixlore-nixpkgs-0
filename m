From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix nix-env eval in cross
Date: Fri, 05 Dec 2025 20:15:22 +0000
Message-ID: <467887.rc2593862859@nixpkgs.nixlore.dev>
In-Reply-To: <467887.rc2593693248@nixpkgs.nixlore.dev>
References: <467887@nixpkgs.nixlore.dev> <467887.rc2593693248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467887#discussion_r2593862859
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
> @@ -10,20 +10,21 @@
>  
>  let
>    # early enough not to rebuild gcc but late enough to have patchelf
> -  earlyPkgs = stdenv.__bootPackages.stdenv.__bootPackages;
> +  earlyPkgs = stdenv.__bootPackages.stdenv.__bootPackages or pkgs;

That's true, but native stdenv still exists, and it seems reasonable to somehow make everything eval on it.

Also, the cygwin stdenv isn't going to have the same stages with the same meanings, so I'm not sure if this sort of thing is really a good idea to start with.  Maybe the stdenvs should do something special for this?

`stdenv.__bootPackagesWithPatchElf or pkgs`?
