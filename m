From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: pass result of lib.systems.equals around rather than recomputing
Date: Mon, 11 May 2026 15:25:54 +0000
Message-ID: <516034.rc3220093854@nixpkgs.nixlore.dev>
In-Reply-To: <516034.patch.5c17c2d6ce97@nixpkgs.nixlore.dev>
References: <516034@nixpkgs.nixlore.dev> <516034.patch.5c17c2d6ce97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516034#discussion_r3220093854
X-GitHub-Login: emilazy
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

We probably shouldn’t make this look like public API. Can you move these to a separate block with an underscore prefix on them and an explanatory comment? Or a hack people sometimes do is `_forDefaults ? { … }`.
