From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] php85: init at 8.5.2
Date: Sun, 18 Jan 2026 08:00:05 +0000
Message-ID: <481104.rc2702204949@nixpkgs.nixlore.dev>
In-Reply-To: <481104.patch.21efaec96ca0@nixpkgs.nixlore.dev>
References: <481104@nixpkgs.nixlore.dev> <481104.patch.21efaec96ca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481104#discussion_r2702204949
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
> @@ -346,6 +346,10 @@ let
>  
>              substituteInPlace $dev/bin/phpize \
>                --replace-fail "$out/lib" "$dev/lib"
> +          ''
> +          + lib.optionalString (lib.versionAtLeast version "8.5") ''
> +            # PHP 8.5+ has lexbor and uri built into core. Extensions like dom

Looks like half of the sentence is missing here.
