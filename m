From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-inkjet-printer-workforce-840-series: init at 1.0.0
Date: Mon, 25 Aug 2025 20:21:46 +0000
Message-ID: <428670.rc2299040757@nixpkgs.nixlore.dev>
In-Reply-To: <428670.patch.19502c059b62@nixpkgs.nixlore.dev>
References: <428670@nixpkgs.nixlore.dev> <428670.patch.19502c059b62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428670#discussion_r2299040757
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-inkjet-printer-workforce-840-series/package.nix b/pkgs/by-name/ep/epson-inkjet-printer-workforce-840-series/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +  #
> +  # Therefore, an archive.org link has been added as a fallback
> +  # option just in case.
> +  src = fetchurl {
> +    # NOTE: Don't forget to update the webarchive link too!
> +    urls = [
> +      "https://download.ebz.epson.net/dsc/op/stable/SRPMS/epson-inkjet-printer-workforce-840-series-${finalAttrs.version}-1lsb3.2.src.rpm"
> +      "https://web.archive.org/web/https://download.ebz.epson.net/dsc/op/stable/SRPMS/epson-inkjet-printer-workforce-840-series-${finalAttrs.version}-1lsb3.2.src.rpm"

I'm not comfortable using `web.archive.org` to bypass EULA acceptance in Nixpkgs.

CC @emilazy for her expert opinion. 

Instead, use `requireFile`. Take a look at this example.

https://github.com/NixOS/nixpkgs/blob/74999234d46a8f234110f0a5479d495b47c47793/pkgs/applications/networking/remote/citrix-workspace/generic.nix#L99-L117
