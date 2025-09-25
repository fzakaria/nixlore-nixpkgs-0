From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Thu, 25 Sep 2025 14:56:53 +0000
Message-ID: <444470.rc2379459409@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2378809152@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2378809152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2379459409
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -701,6 +706,14 @@ let
> [...]
>              }
>            )
> +          // optionalAttrs (isWindows || isCygwin) {
> +            allowedImpureDLLs =
> +              allowedImpureDLLs
> +              ++ lib.optionals isCygwin [
> +                "KERNEL32.dll"
> +                "cygwin1.dll"

I'm not 100% sure how this is going to work in the end, but essentially the physical cygwin1.dll file is the kernel, so if you run something cross-compiled in an existing cygwin environment, you want it to find the one currently being used (probably from $PATH).

Activating a full runnable system will likely involve copying cygwin1.dll to a consistent location (e.g. /bin/cygwin1.dll) and booting it with $PATH.  On upgrading the DLL we'd need to make sure all processes using it are killed, and then copy it over.  That would be similar to rebooting on a linux nixos system.
