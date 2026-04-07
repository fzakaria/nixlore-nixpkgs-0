From: "jajpater" <jajpater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-kyodialog: replace pypdf3 with pypdf
Date: Tue, 07 Apr 2026 10:01:51 +0000
Message-ID: <506381.rc3044256896@nixpkgs.nixlore.dev>
In-Reply-To: <506381.rc3039573415@nixpkgs.nixlore.dev>
References: <506381@nixpkgs.nixlore.dev> <506381.rc3039573415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506381#discussion_r3044256896
X-GitHub-Login: jajpater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-kyodialog/package.nix b/pkgs/by-name/cu/cups-kyodialog/package.nix
> @@ -94,6 +95,16 @@ stdenv.mkDerivation rec {
> [...]
> +      --replace-fail 'CONFIG_DIR = "/usr/share/kyocera/"' 'CONFIG_DIR = "'"$out"'/share/kyocera/"' \
> +      --replace-fail 'PdfFileReader' 'PdfReader' \
> +      --replace-fail 'PdfFileWriter()' 'PdfWriter()' \
> +      --replace-fail 'base_pdf.getNumPages()' 'len(base_pdf.pages)' \
> +      --replace-fail 'watermark_pdf.getPage(0)' 'watermark_pdf.pages[0]' \
> +      --replace-fail 'base_pdf.getPage(p)' 'base_pdf.pages[p]' \
> +      --replace-fail 'page.mergePage(watermark)' 'page.merge_page(watermark)' \
> +      --replace-fail 'new_pdf.addPage(page)' 'new_pdf.add_page(page)'

I moved the Python-related changes (PyPDF3 → pypdf and API adjustments) into a patch file (`pypdf.patch`), so they are now applied during `patchPhase` instead of using multiple `substituteInPlace` calls.

I kept the `CONFIG_DIR` replacement in `installPhase`, since that part is Nix-specific and depends on `$out`.

The package builds successfully with these changes. Please let me know if this is what you meant and/or if you'd prefer the `CONFIG_DIR` change handled differently.
