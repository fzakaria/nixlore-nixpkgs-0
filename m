From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: enable fortify when using clang
Date: Sun, 05 Apr 2026 04:29:30 +0000
Message-ID: <506853.rc3036390275@nixpkgs.nixlore.dev>
In-Reply-To: <506853.rc3036366314@nixpkgs.nixlore.dev>
References: <506853@nixpkgs.nixlore.dev> <506853.rc3036366314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506853#discussion_r3036390275
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/default.nix b/pkgs/applications/editors/vim/default.nix
> @@ -17,7 +17,7 @@
>  }:
>  
>  let
> -  common = callPackage ./common.nix { };
> +  common = callPackage ./common.nix { inherit stdenv; };

What else would you propose passing? `stdenv.cc` is the compiler we're building with so I figured that this was the simplest way to test which compiler it is.
