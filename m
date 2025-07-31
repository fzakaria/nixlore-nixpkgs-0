From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: fix build for musl
Date: Thu, 31 Jul 2025 11:38:59 +0000
Message-ID: <429585.rc2245140129@nixpkgs.nixlore.dev>
In-Reply-To: <429585.rc2244407997@nixpkgs.nixlore.dev>
References: <429585@nixpkgs.nixlore.dev> <429585.rc2244407997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429585#discussion_r2245140129
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e2/e2fsprogs/package.nix b/pkgs/by-name/e2/e2fsprogs/package.nix
> @@ -24,6 +24,14 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  patches = [
> +    (fetchurl {
> +      name = "musl.patch";
> +      url = "https://lore.kernel.org/linux-ext4/20250722194053.GO2672022@frogsfrogsfrogs/raw";
> +      hash = "sha256-8I5bBZB9VA8wHXYJc8f9xSVBs1cTzj+5+4fVY/Ojvxw=";
> +    })

> > I also think it's much easier to note if the patch can be dropped, and if so when, now; then to crawl for it again sometime in the future by someone (maybe even myself) who has no context of the patch. It saves work at no cost.
> 
> This confuses me. If there's no comment, but the patch doesn't apply, the first thing to check would be if it had been accepted upstream, and to drop it if so. How does a comment telling you to drop it if it's been accepted upstream speed up that process?

Upstream can change in such a way that the build succeeds even through the patches are not necessary anymore. For me it happened a few times so I have this habit so I can tell right away. Plus it really doesn't hurt.

And suppose here it updates and doesn't build. Isn't it easier to not have to dig through lore.kernel.org and read the whole email message to understand it's a patch about to be upstreamed and not a hotfix? I don't understand the why to not document additional information when it's useful and could save people time.

> which doesn't make it clear at all why Nixpkgs would be including this patch in particular.

The comment also aims to address that, if it convinces you. It supplements information outside the patch.
