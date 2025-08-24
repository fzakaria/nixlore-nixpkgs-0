From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.pypdfium2: 4.30.1 -> 5.0.0
Date: Sun, 24 Aug 2025 18:44:43 +0000
Message-ID: <436330.rc2296766356@nixpkgs.nixlore.dev>
In-Reply-To: <436330.rc2296754287@nixpkgs.nixlore.dev>
References: <436330@nixpkgs.nixlore.dev> <436330.rc2296754287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436330#discussion_r2296766356
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
> @@ -80,43 +58,25 @@ buildPythonPackage rec {
> [...]
> -    '';
> -  env.PDFIUM_PLATFORM = "system:${pdfiumVersion}";
> +    {
> +      PDFIUM_PLATFORM = "system-search:${pdfium-binaries.version}";
> +      PDFIUM_HEADERS = "${pdfium-binaries}/include";
> +      PDFIUM_BINARY = "${pdfium-binaries}/lib/libpdfium${stdenv.targetPlatform.extensions.sharedLibrary}";
> +      LD_LIBRARY_PATH = ldPath;
> +      DYLD_LIBRARY_PATH = ldPath;

Indeed.
