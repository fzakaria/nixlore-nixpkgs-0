From: "heichro" <heichro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-inkjet-printer-workforce-840-series: init at 1.0.0
Date: Tue, 26 Aug 2025 07:29:27 +0000
Message-ID: <428670.rc2300066598@nixpkgs.nixlore.dev>
In-Reply-To: <428670.rc2299040757@nixpkgs.nixlore.dev>
References: <428670@nixpkgs.nixlore.dev> <428670.rc2299040757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428670#discussion_r2300066598
X-GitHub-Login: heichro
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

The `web.archive.org` link isn't meant to bypass EULA acceptance.

I wasn't even aware that this would work. You learn something new every day. For me, `web.archive.org` is just a snapshot of the internet where I can find websites that no longer exist or no longer function properly, etc.

And in my case, that's what's needed: It is a fallback option due to the fact that the Epson download server has been rejecting non-browser-based requests for some time now. At the moment, I have no other solution for this.

I'm not sure if I really want to go the `requireFile` route. I'd rather use a working Epson download link. Hence the detour via `web.archive.org`.
