From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apostrophe: 3.4 -> 3.5
Date: Sun, 22 Nov 2026 16:36:10 +0000
Message-ID: <576276.rc4658972365@nixpkgs.nixlore.dev>
In-Reply-To: <576276.patch.2373049a061f@nixpkgs.nixlore.dev>
References: <576276@nixpkgs.nixlore.dev> <576276.patch.2373049a061f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576276#discussion_r4658972365
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apostrophe/package.nix b/pkgs/by-name/ap/apostrophe/package.nix
> @@ -56,8 +57,13 @@ python312Packages.buildPythonApplication {
> [...]
> -      --replace-fail "--mathjax" "--mathjax=file://${mathjax}/lib/node_modules/mathjax/tex-chtml-full.js"
> +    substituteInPlace apostrophe/preview_converter.py apostrophe/export_dialog.py \
> +      --replace-fail "--math-method=mathjax" "--mathjax=file://${mathjax}/lib/node_modules/mathjax/tex-chtml.js"
> +  ''
> +  # pandoc's PDF writer needs a writable working directory
> +  + ''
> +    substituteInPlace apostrophe/main_window.py \
> +      --replace-fail 'os.chdir("/")' 'os.chdir("/tmp")'

Maybe also need to add the relevant `import` (untested).

```suggestion
      --replace-fail 'os.chdir("/")' 'os.chdir(tempfile.gettempdir())'
```

(Hopefully typst is well behaved and never overwrites stuff…)

I think this strange choice is because upstream just assumes it runs inside flatpak? I think this is worth reporting upstream and linking here, so we can track progress on that.

Maybe even submit that as a patch?
