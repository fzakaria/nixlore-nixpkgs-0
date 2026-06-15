From: "nix-julia" <nix-julia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vazir-fonts: rename to vazirmatn and use installFonts hook
Date: Mon, 15 Jun 2026 16:19:46 +0000
Message-ID: <531957.rc3414961039@nixpkgs.nixlore.dev>
In-Reply-To: <531957.rc3414770977@nixpkgs.nixlore.dev>
References: <531957@nixpkgs.nixlore.dev> <531957.rc3414770977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531957#discussion_r3414961039
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vazirmatn/package.nix b/pkgs/by-name/va/vazirmatn/package.nix
> @@ -2,34 +2,36 @@
> [...]
> +    tag = "v${finalAttrs.version}";
>      hash = "sha256-C1UtfrRFzz0uv/hj8e7huXe4sNd5h7ozVhirWEAyXGg=";
>    };
> -
> +  __structuredAttrs = true;
> +  strictDeps = true;
>    dontBuild = true;
> +  dontInstallWebfonts = true;

```bash
       > ERROR: installFonts: Consider adding "webfont" to outputs to install woff/woff2 files.
       > ERROR: installFonts: Alternatively, set dontInstallWebfonts to silence this.
```

I didn't see any woff files, so i chose the second hint of error, but i'll change it now :heavy_check_mark:
