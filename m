From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] runc: fix cross-compilation
Date: Fri, 12 Sep 2025 14:08:41 +0000
Message-ID: <442372.rc2344380149@nixpkgs.nixlore.dev>
In-Reply-To: <442372.patch.f63cfe57afdf@nixpkgs.nixlore.dev>
References: <442372@nixpkgs.nixlore.dev> <442372.patch.f63cfe57afdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442372#discussion_r2344380149
X-GitHub-Login: wegank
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

Does `stdenv.shell` work?
