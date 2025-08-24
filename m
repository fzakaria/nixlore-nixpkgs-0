From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.pypdfium2: 4.30.1 -> 5.0.0
Date: Sun, 24 Aug 2025 18:48:10 +0000
Message-ID: <436330.rc2296767140@nixpkgs.nixlore.dev>
In-Reply-To: <436330.rc2296756254@nixpkgs.nixlore.dev>
References: <436330@nixpkgs.nixlore.dev> <436330.rc2296756254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436330#discussion_r2296767140
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
> @@ -80,43 +58,25 @@ buildPythonPackage rec {
> [...]
> -        --replace-fail 'PdfiumVer.to_full(build)._asdict()' \
> -                       '{"major": 133, "minor": 0, "build": ${pdfiumVersion}, "patch": 1}'
> -    '';
> -  env.PDFIUM_PLATFORM = "system:${pdfiumVersion}";
> +    {
> +      PDFIUM_PLATFORM = "system-search:${pdfium-binaries.version}";
> +      PDFIUM_HEADERS = "${pdfium-binaries}/include";
> +      PDFIUM_BINARY = "${pdfium-binaries}/lib/libpdfium${stdenv.targetPlatform.extensions.sharedLibrary}";

Huh interesting. A bit too magical though, I'd probably keep the existing approach. But thanks for pointing it out.
