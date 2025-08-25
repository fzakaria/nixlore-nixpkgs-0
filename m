From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esptool: add shell completions
Date: Mon, 25 Aug 2025 16:25:07 +0000
Message-ID: <436586.rc2298554152@nixpkgs.nixlore.dev>
In-Reply-To: <436586.rc2298509417@nixpkgs.nixlore.dev>
References: <436586@nixpkgs.nixlore.dev> <436586.rc2298509417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436586#discussion_r2298554152
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esptool/package.nix b/pkgs/by-name/es/esptool/package.nix
> @@ -43,9 +45,30 @@ python3Packages.buildPythonApplication rec {
> [...]
> -  '';
> +  ''
> +  +
> +    lib.strings.concatMapStrings
> +      (
> +        cmd:
> +        # Unfortunately, espsecure and espefuse do not run in cross-compilation
> +        lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform || cmd == "esptool") ''

Pff, now the line was too long and it failed the formatter check. Fixed.
