From: "heichro" <heichro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-inkjet-printer-workforce-840-series: init at 1.0.0
Date: Tue, 26 Aug 2025 07:29:17 +0000
Message-ID: <428670.rc2300066209@nixpkgs.nixlore.dev>
In-Reply-To: <428670.rc2299032649@nixpkgs.nixlore.dev>
References: <428670@nixpkgs.nixlore.dev> <428670.rc2299032649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428670#discussion_r2300066209
X-GitHub-Login: heichro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-inkjet-printer-workforce-840-series/package.nix b/pkgs/by-name/ep/epson-inkjet-printer-workforce-840-series/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +        };
> +      }
> +      ```
> +    '';
> +    downloadPage = "http://download.ebz.epson.net/dsc/du/02/DriverDownloadInfo.do?LG2=EN&CN2=&DSCMI=16839&DSCCHK=3d7bc6bdfca08006abfb859fb1967183156a7252";
> +    license = with lib.licenses; [
> +      lgpl21
> +      epson

If I'm not mistaken, in `nixpkgs/lib/licenses.nix` the Epson Avasys Public License is `eapl`, not `epson`.

Unfortunately, I'm a little confused about this topic.

The `epson` entry in `nixpkgs/lib/licenses.nix` and the  _Epson's Software License Agreement_ link on the Epson download page both point to https://download.ebz.epson.net/dsc/du/02/eula/global/LINUX_EN.html, and there it says

    [Inkjet Printer]
    1.Epson Inkjet Printer Driver (ESC/P) for Linux
    - EPSON END USER SOFTWARE LICENSE AGREEMENT
    - GNU Lesser General Public License

An this EPSON END USER SOFTWARE LICENSE AGREEMENT points to your https://download.ebz.epson.net/la/linux/inkjet_for_linux.html.

When I look at existing derivations for Epson drivers in `nixpkgs/pkgs/by-name/ep/` (e.g. `epson-201106w`, `epson-201207w`, `epson_201310w`), I also see these licenses (`lgpl21`and `epson`), and their download page refers to the same link as this driver, namely https://download.ebz.epson.net/dsc/du/02/eula/global/LINUX_EN.html. Therefore, I think that the licenses should be correct as they are. But my knowledge of the subject is limited.

If that's not the case, then a new entry might be a good idea, because then other existing Epson driver derivations would also be affected.

Just in case, here is the link to the corresponding Open Printing website: https://www.openprinting.org/driver/epson-workforce-840.

**By the way**: The package is only built if it is named in `nixpkgs.config.allowUnfreePredicate`. Therefore, I don't really understand the suggestion to use unfree for the license here. Isn't an entry in `nixpkgs.config.allowUnfreePredicate` sufficient?
