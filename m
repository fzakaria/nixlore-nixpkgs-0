From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scantpaper: init at 3.0.6
Date: Sun, 29 Mar 2026 10:53:03 +0000
Message-ID: <504660.rc3006022759@nixpkgs.nixlore.dev>
In-Reply-To: <504660.patch.b59d920e2bec@nixpkgs.nixlore.dev>
References: <504660@nixpkgs.nixlore.dev> <504660.patch.b59d920e2bec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504660#discussion_r3006022759
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +      ghostscript
> +      fontconfig
> +    ]
> +    ++ runtimeExecDeps;
> +
> +  env.FONTCONFIG_FILE = makeFontsConf {
> +    fontDirectories = [ dejavu_fonts ];
> +  };

A few tests are failing with the following error, which I suspect is due to a font config or detection issue.

Failure from scantpaper/tests/test_1111_save_pdf.py:
```
scantpaper> E               subprocess.CalledProcessError: Command '['magick', 'label:The quick brown fox', '-alpha', 'Off', '-depth', '1',  '-colorspace', 'Gray', '-family', 'DejaVu Sans', '-pointsize', '12', '-units', 'PixelsPerInch', '-density', '300', '-border', '20x10', '/build/tmphfezhotq.png']' returned non-zero exit status 1.
scantpaper>
scantpaper> /nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/subprocess.py:577: CalledProcessError
scantpaper> ----------------------------- Captured stderr call -----------------------------
scantpaper> magick: unable to read font `' @ error/annotate.c/RenderFreetype/1660.
```

I'm not sure whether the way I'm adding the fonts to the test sandbox is the correct one, or whether there is another issue here. Help is welcome.
