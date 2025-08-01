From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems, windows: Add MinGW tuple
Date: Fri, 01 Aug 2025 19:21:03 +0000
Message-ID: <430184.rc2248713716@nixpkgs.nixlore.dev>
In-Reply-To: <430184.patch.2c2588b1c204@nixpkgs.nixlore.dev>
References: <430184@nixpkgs.nixlore.dev> <430184.patch.2c2588b1c204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430184#discussion_r2248713716
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
> @@ -108,6 +108,9 @@ let
>      "aarch64-windows"
>      "x86_64-windows"
>      "i686-windows"
> +    "x86_64-mingw"
> +    "i686-mingw"
> +    "aarch64-mingw"

These are supposed to match the doubles Nix would use for `builtins.currentSystem` when built for that platform, so this is only correct if that would report mingw on mingw.

But that raises another problem I hadn't noticed before: @Ericson2314, it doesn't look like any attempt to preserve compatibility was made when the double generation logic was ported to Meson.  For example, power64-linux will now be detected as ppc64-linux, and then not recognised by Nixpkgs.  That seems not good!  Now a Nix built on that platform won't be able to do anything useful with Nixpkgs, so I think that probably needs to be addressed in Nix to restore the old behaviour, which shouldn't have been changed and shouldn't change again in future…
