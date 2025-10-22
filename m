From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: make rootcint and genreflex available again
Date: Wed, 22 Oct 2025 16:12:51 +0000
Message-ID: <437927.rc2452624321@nixpkgs.nixlore.dev>
In-Reply-To: <437927.rc2316502615@nixpkgs.nixlore.dev>
References: <437927@nixpkgs.nixlore.dev> <437927.rc2316502615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437927#discussion_r2452624321
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/Build-rootcint-and-genreflex-as-separate-targets.patch b/pkgs/by-name/ro/root/Build-rootcint-and-genreflex-as-separate-targets.patch
> @@ -0,0 +1,108 @@
> [...]
> ++    set_property(TARGET ${exe_name} APPEND_STRING PROPERTY LINK_FLAGS " -STACK:4000000")
> +   endif()
> +-endif()
> ++endforeach()
> ++
> ++# To inherit the dependencies from rootcling
> ++add_dependencies(genreflex rootcling)
> ++add_dependencies(rootcint rootcint)

The upstream commit has been merged!

But sorry, fetchpatch can't be used, because of merge conflicts in the commit when trying to apply it to the 6.36 release.
