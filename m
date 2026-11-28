From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fonts/gdouros: fix dead source
Date: Sat, 28 Nov 2026 20:03:14 +0000
Message-ID: <593521.rc4728608765@nixpkgs.nixlore.dev>
In-Reply-To: <593521.patch.d0a02942e736@nixpkgs.nixlore.dev>
References: <593521@nixpkgs.nixlore.dev> <593521.patch.d0a02942e736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593521#discussion_r4728608765
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/gdouros/default.nix b/pkgs/data/fonts/gdouros/default.nix
> @@ -1,100 +1,81 @@
> [...]
>          inherit description;
> -        # see https://web.archive.org/web/20221006174450/https://dn-works.com/wp-content/uploads/2020/UFAS-Docs/License.pdf
> -        # quite draconian: non-commercial, no modifications,
> -        # no redistribution, "a single instantiation and no
> -        # network installation"
> -        license = lib.licenses.unfree;
> +        # see https://metadata.ftp-master.debian.org/changelogs//main/t/ttf-ancient-fonts/ttf-ancient-fonts_2.60-5_copyright
> +        license = lib.licenses.free;

Not blocking.

Perhaps

```nix
license = lib.licenses.mkLicense {
  shortName = "dourosFreeFont";
  url = "https://metadata.ftp-master.debian.org/changelogs//main/t/ttf-ancient-fonts/ttf-ancient-fonts_2.60-5_copyright";
}
```
