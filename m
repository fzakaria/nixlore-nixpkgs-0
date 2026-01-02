From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstrophe: fix build with GCC 15
Date: Fri, 02 Jan 2026 06:39:38 +0000
Message-ID: <476129.rc2656947559@nixpkgs.nixlore.dev>
In-Reply-To: <476129.patch.c9605a59e0a5@nixpkgs.nixlore.dev>
References: <476129@nixpkgs.nixlore.dev> <476129.patch.c9605a59e0a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476129#discussion_r2656947559
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libstrophe/package.nix b/pkgs/by-name/li/libstrophe/package.nix
> @@ -22,10 +22,16 @@ stdenv.mkDerivation rec {
>      hash = "sha256-53O8hHyw9y0Bzs+BpGouAxuSGJxh6NSNNWZqi7RHAsY=";
>    };
>  
> +  patches = [
> +    # Newer GCC rejects implicitly weak-typed pointer casting.
> +    ./pointer-cast.patch

Please also submit this patch and link PR here
