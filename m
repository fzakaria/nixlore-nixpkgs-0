From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: enable fortify when using clang
Date: Sun, 05 Apr 2026 03:54:30 +0000
Message-ID: <506853.rc3036366314@nixpkgs.nixlore.dev>
In-Reply-To: <506853.patch.4a1a222f73ca@nixpkgs.nixlore.dev>
References: <506853@nixpkgs.nixlore.dev> <506853.patch.4a1a222f73ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506853#discussion_r3036366314
X-GitHub-Login: philiptaron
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

This looks really error-prone to me to pass through just `stdenv`.
