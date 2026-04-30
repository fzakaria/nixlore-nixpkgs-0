From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: Allow setting --enable-cxx-flags in platform
Date: Thu, 30 Apr 2026 22:10:22 +0000
Message-ID: <473799.rc3171114961@nixpkgs.nixlore.dev>
In-Reply-To: <473799.rc2647183968@nixpkgs.nixlore.dev>
References: <473799@nixpkgs.nixlore.dev> <473799.rc2647183968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473799#discussion_r3171114961
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/pre-configure.nix b/pkgs/development/compilers/gcc/common/pre-configure.nix
> @@ -83,3 +83,14 @@ lib.optionalString (hostPlatform.isSunOS && hostPlatform.is64bit) ''
>  + lib.optionalString (
>    (!lib.systems.equals targetPlatform hostPlatform) && withoutTargetLibc && enableShared
>  ) (import ./libgcc-buildstuff.nix { inherit lib stdenv; })
> +
> +# Allow setting --enable-cxx-flags (https://gcc.gnu.org/onlinedocs/libstdc++/manual/configure.html)
> +# This would better belong in platform-flags.nix, but this value contains spaces, which configureFlags does not support.

Sorry for such a late response here, didn't notice your message.
I'm happy to put up a PR to turn that on so flags with spaces can be used, so I've raised https://github.com/NixOS/nixpkgs/pull/515205
