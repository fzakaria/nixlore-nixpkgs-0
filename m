From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: make rootcint and genreflex available again
Date: Tue, 02 Sep 2025 16:17:01 +0000
Message-ID: <437927.rc2316578566@nixpkgs.nixlore.dev>
In-Reply-To: <437927.rc2316502615@nixpkgs.nixlore.dev>
References: <437927@nixpkgs.nixlore.dev> <437927.rc2316502615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437927#discussion_r2316578566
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

Ah cool! Yes that's true. Sorry I forgot about the upstream PR, I'll follow up there
