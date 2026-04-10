From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnss-sdr: fix build against boost 1.89
Date: Fri, 10 Apr 2026 23:46:46 +0000
Message-ID: <508646.rc3067164615@nixpkgs.nixlore.dev>
In-Reply-To: <508646.rc3067160740@nixpkgs.nixlore.dev>
References: <508646@nixpkgs.nixlore.dev> <508646.rc3067160740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508646#discussion_r3067164615
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnss-sdr/boost-1.89.patch b/pkgs/by-name/gn/gnss-sdr/boost-1.89.patch
> @@ -0,0 +1,28 @@
> [...]
> + endif()
> +@@ -827,6 +827,13 @@ if(POLICY CMP0093)
> + endif()
> + set_package_properties(Boost PROPERTIES
> +     DESCRIPTION "Portable C++ source libraries (found: v${Boost_VERSION_STRING})"
> + )
> ++
> ++if(NOT TARGET Boost::system)

...or just fetchDebianPatch
https://sources.debian.org/patches/gnss-sdr/0.0.20-2/boost1.90.diff/
