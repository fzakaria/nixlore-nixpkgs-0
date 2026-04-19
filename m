From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld64: 954.16 -> 956.6
Date: Sun, 19 Apr 2026 02:15:44 +0000
Message-ID: <510469.rc3106162920@nixpkgs.nixlore.dev>
In-Reply-To: <510469.patch.718273bab006@nixpkgs.nixlore.dev>
References: <510469@nixpkgs.nixlore.dev> <510469.patch.718273bab006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510469#discussion_r3106162920
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
> @@ -19,25 +19,34 @@ let
> [...]
>      # Provides the source files used in the vendored libtapi. The libtapi derivation puts `tapi-src` first.
>      libtapi = lib.head libtapi.srcs;
>    };
>  
> -  ld64src = lib.escapeShellArg "${otherSrcs.ld64}";
> +  dyldinfoSrc = lib.escapeShellArg "${otherSrcs.dyldinfo}";
> +  machocheckerSrc = lib.escapeShellArg "${otherSrcs.machochecker}";
> +  libprunetrieSrc = lib.escapeShellArg "${otherSrcs.machochecker}";

Nit: It wasn't immediately obvious to me whether reusing `machochecker` here was intentional. A comment would help.

```suggestion
  libprunetrieSrc = lib.escapeShellArg "${otherSrcs.machochecker}"; # prunetrie unchanged from 954.16 until its removal in 956.6
```
