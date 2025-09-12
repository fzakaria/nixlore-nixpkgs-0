From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] runc: fix cross-compilation
Date: Fri, 12 Sep 2025 14:31:08 +0000
Message-ID: <442372.rc2344442500@nixpkgs.nixlore.dev>
In-Reply-To: <442372.rc2344380149@nixpkgs.nixlore.dev>
References: <442372@nixpkgs.nixlore.dev> <442372.rc2344380149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442372#discussion_r2344442500
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/runc/package.nix b/pkgs/by-name/ru/runc/package.nix
> @@ -47,7 +47,7 @@ buildGoModule rec {
>  
>    makeFlags = [
>      "BUILDTAGS+=seccomp"
> -    "SHELL=${runtimeShell}"
> +    "SHELL=${buildPackages.runtimeShell}"

@wegank Yep, that works and looks even cleaner. Not cause rebuild, btw
