From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glib: fix build on Darwin
Date: Sun, 28 Jun 2026 19:26:26 +0000
Message-ID: <536363.rc3488414657@nixpkgs.nixlore.dev>
In-Reply-To: <536363.rc3488295183@nixpkgs.nixlore.dev>
References: <536363@nixpkgs.nixlore.dev> <536363.rc3488295183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536363#discussion_r3488414657
X-GitHub-Login: emilazy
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

Using the native build system flags is generally better for https://github.com/NixOS/nixpkgs/issues/79303 reasons, but it shouldn’t matter much for something like this.
