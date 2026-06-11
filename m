From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: Prepare late-stage packages for cross-compilation
Date: Thu, 11 Jun 2026 10:44:37 +0000
Message-ID: <507836.rc3395216130@nixpkgs.nixlore.dev>
In-Reply-To: <507836.patch.745f12467cb3@nixpkgs.nixlore.dev>
References: <507836@nixpkgs.nixlore.dev> <507836.patch.745f12467cb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507836#discussion_r3395216130
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
> @@ -291,6 +301,7 @@ lib.makeScope
>          };
>  
>          musl-static = callPackage ./musl/static.nix {
> +          libgcc = gcc-latest;

Shouldn't this be the unwrapped compiler? Afaict, the wrapper only has `bin` but where we use this attr we're pulling stuff out of `lib`.

It seems to work here because gcc ignores the paths that don't exist and the wrapper adds the correct ones, but it doesn't seem that that was the intention here.
