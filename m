From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Wed, 24 Sep 2025 16:59:52 +0000
Message-ID: <444470.rc2376441895@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2376137853@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2376137853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2376441895
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/cygwin/newlib-cygwin/default.nix b/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +    newlib-cygwin-headers.patches
> +    ++ [
> +      # https://cygwin.com/pipermail/cygwin-developers/2020-September/011970.html
> +      # This is required for boost coroutines to work. After we get to the point
> +      # where nix runs on cygwin, we can attempt to upstream this again.
> +      ./store-tls-pointer-in-win32-tls.patch
> +    ]
> +    ++ lib.optional (stdenvNoLibc.hostPlatform != stdenvNoLibc.buildPlatform) ./fix-cross.patch;

I can't be 100% sure it breaks it until we get cygwin hosted builds, but IMO it's too hacky to use unconditionally.  I'd rather assume it's not needed for now, and see where we end up.  We can clean up and upstream after that.
