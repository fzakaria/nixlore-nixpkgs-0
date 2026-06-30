From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl: fix mingw build
Date: Tue, 30 Jun 2026 12:29:38 +0000
Message-ID: <534407.rc3498697117@nixpkgs.nixlore.dev>
In-Reply-To: <534407.patch.9c42762ee8ff@nixpkgs.nixlore.dev>
References: <534407@nixpkgs.nixlore.dev> <534407.patch.9c42762ee8ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534407#discussion_r3498697117
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
> @@ -28,27 +29,38 @@ let
> [...]
> -    preConfigure = ''
> -      cd unix
> -    '';
> +    preConfigure =
> +      if stdenv.hostPlatform.isMinGW then
> +        ''
> +          cd win
> +        ''

Is this needed for `stdenv.hostPlatform.isWindows` as well?
