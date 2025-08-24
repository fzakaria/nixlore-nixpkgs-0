From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.pypdfium2: 4.30.1 -> 5.0.0
Date: Sun, 24 Aug 2025 18:07:24 +0000
Message-ID: <436330.rc2296756254@nixpkgs.nixlore.dev>
In-Reply-To: <436330.patch.fbf2b41342f1@nixpkgs.nixlore.dev>
References: <436330@nixpkgs.nixlore.dev> <436330.patch.fbf2b41342f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436330#discussion_r2296756254
X-GitHub-Login: mara004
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

Tip: We also have [built-in formatting in pypdfium2-ctypesgen's libraryloader](https://github.com/pypdfium2-team/ctypesgen/blob/3961621c3e057015362db82471e07f3a57822b15/src/ctypesgen/libraryloader.py#L21) so something like `${pdfium-binaries}/lib/{prefix}{name}.{suffix}` should work too.

Your approach is also OK though.
