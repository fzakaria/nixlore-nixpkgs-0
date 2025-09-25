From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Thu, 25 Sep 2025 13:59:51 +0000
Message-ID: <444470.rc2379235184@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2376132938@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2376132938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2379235184
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/cygwin/default.nix b/pkgs/os-specific/cygwin/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    in
> +    {
> +      w32api = callPackage ./w32api { };
> +      w32api-headers = callPackage ./w32api/headers.nix { };
> +
> +      newlib-cygwin = callPackage ./newlib-cygwin { };
> +      # this is here to avoid symlinks being made to cygwin1.dll in /nix/store
> +      newlib-cygwin-nobin = callPackage ./newlib-cygwin/nobin.nix { };

> I would just put it in a lib output.

I might try that, but it's a bit unusual because typically shared libs on cygwin are in `$bin/bin/cyg*.dll`.
