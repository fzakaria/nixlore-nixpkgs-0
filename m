From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: pass result of lib.systems.equals around rather than recomputing
Date: Mon, 11 May 2026 17:36:07 +0000
Message-ID: <516034.rc3220916359@nixpkgs.nixlore.dev>
In-Reply-To: <516034.rc3220093854@nixpkgs.nixlore.dev>
References: <516034@nixpkgs.nixlore.dev> <516034.rc3220093854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516034#discussion_r3220916359
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -35,8 +35,10 @@
>    zlib ? null,
>    libucontext ? null,
>    gnat-bootstrap ? null,
> +  buildIsHost ? lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform,
> +  hostIsTarget ? lib.systems.equals stdenv.hostPlatform stdenv.targetPlatform,

Done.
