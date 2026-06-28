From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glib: fix build on Darwin
Date: Sun, 28 Jun 2026 17:48:25 +0000
Message-ID: <536363.rc3488295183@nixpkgs.nixlore.dev>
In-Reply-To: <536363.patch.b799c7b11402@nixpkgs.nixlore.dev>
References: <536363@nixpkgs.nixlore.dev> <536363.patch.b799c7b11402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536363#discussion_r3488295183
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
> @@ -253,6 +256,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      DETERMINISTIC_BUILD = 1;
> +  }
> +  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +    # Work around ld64 hardening issue.
> +    #
> +    # TODO: Clean up on `staging`.
> +    CC_LD = "lld";
> +    OBJC_LD = "lld";

When I did this, I used `NIX_CFLAGS_LINK = "-fuse-ld=lld";`. Is there a reason to prefer one way over the other?
