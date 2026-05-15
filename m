From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-cjk-serif: use installFonts, finalAttrs and rootDir
Date: Fri, 15 May 2026 21:38:50 +0000
Message-ID: <513540.rc3251135404@nixpkgs.nixlore.dev>
In-Reply-To: <513540.rc3143254511@nixpkgs.nixlore.dev>
References: <513540@nixpkgs.nixlore.dev> <513540.rc3143254511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513540#discussion_r3251135404
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix b/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix
> @@ -2,33 +2,30 @@
> [...]
> -      font-path = if static then "Serif/OTC/*.ttc" else "Serif/Variable/OTC/*.otf.ttc";
> -    in
> -    ''
> -      install -m444 -Dt $out/share/fonts/opentype/noto-cjk ${font-path}
> -    '';
> +  sourceRoot = "source/${if static then "Serif/OTC" else "Serif/Variable/OTC"}";
> +
> +  nativeBuildInputs = [ installFonts ];

Hi, sorry for the delay.
I did some research:

- Upstream says [TTC may be used as a backward compatibility file extension](https://github.com/notofonts/noto-cjk/issues/50).
- Fedora [packages noto-cjk under `share/fonts/google-noto`](https://packages.fedoraproject.org/pkgs/google-noto-fonts/google-noto-serif-fonts/fedora-rawhide.html).
- Debian [packages noto-cjk with ttc extension under `share/fonts/opentype`](https://packages.debian.org/trixie/all/fonts-noto-cjk/filelist).
- Previously the package was put into the `opentype` folder.
- file command says opentype
  ```
  $ file result/share/fonts/truetype/NotoSerifCJK-VF.otf.ttc
  result/share/fonts/truetype/NotoSerifCJK-VF.otf.ttc: OpenType font collection data, 1.0, 5 fonts, at 0x20 OpenType Font data, 21 tables, 1st "BASE"
  ```


Would it be possible to keep using the opentype folder with the new hook? I think this would be more coherent. However please do let me know if there's a reason this doesn't matter. Thanks :)
