From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Thu, 25 Sep 2025 11:43:12 +0000
Message-ID: <444470.rc2378809152@nixpkgs.nixlore.dev>
In-Reply-To: <444470.patch.e098bea39d9d@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.patch.e098bea39d9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2378809152
X-GitHub-Login: alyssais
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

Reading this I assumed allowedImpureDLLs would be for things that were part of Windows, but presambly cygwin1.dll isn't — why is it an allowed impure DLL?
