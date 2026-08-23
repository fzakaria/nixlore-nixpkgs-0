From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] koboldcpp: refactor, 1.119 -> 1.124
Date: Sun, 23 Aug 2026 18:56:10 +0000
Message-ID: <537338.rc3839320462@nixpkgs.nixlore.dev>
In-Reply-To: <537338.patch.c35a372aa83b@nixpkgs.nixlore.dev>
References: <537338@nixpkgs.nixlore.dev> <537338.patch.c35a372aa83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537338#discussion_r3839320462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -139,6 +140,22 @@ let
> [...]
> +    "koboldcpp_vulkan_failsafe"
> +    "koboldcpp_vulkan_noavx2"
> +  ];
> +
> +  # libcuda is supplied by the host driver and is unavailable in the
> +  # build sandbox. Every other installed backend can be load-tested
> +  # hermetically
> +  loadableLibraries = lib.remove "koboldcpp_cublas" libraries;

This could be worked around with nix-required-mounts but that does not work for remote builds, yet.
