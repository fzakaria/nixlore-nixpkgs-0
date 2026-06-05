From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bootstrap rust
Date: Fri, 05 Jun 2026 10:41:01 +0000
Message-ID: <528074.rc3362090521@nixpkgs.nixlore.dev>
In-Reply-To: <528074.patch.b4e0d9b9dbf5@nixpkgs.nixlore.dev>
References: <528074@nixpkgs.nixlore.dev> <528074.patch.b4e0d9b9dbf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528074#discussion_r3362090521
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mrustc/bootstrap.nix b/pkgs/development/compilers/mrustc/bootstrap.nix
> @@ -18,11 +18,21 @@
>  }:
>  
>  let
> -  mrustcTargetVersion = "1.54";
> -  rustcVersion = "1.54.0";
> +  # rustc 1.90 is built with LLVM 21 (matches Nixpkgs' default llvmPackages).

"matches Nixpkgs' default llvmPackages" might be true now, but I'm very wary of adding this sort of comment unless there's some reason we think either (a) it's going to be true indefinitely or (b) if and when it changes, there's something to make sure we update this comment.
