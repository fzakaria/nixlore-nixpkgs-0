From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Sat, 10 Oct 2026 12:10:09 +0000
Message-ID: <571418.rc4237561564@nixpkgs.nixlore.dev>
In-Reply-To: <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev> <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#discussion_r4237561564
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +in
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "photocraft";
> +  version = "0.6.0";
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +

i saw they also have craftFonts which you can package separately (see mine here https://github.com/NixOS/nixpkgs/commit/0569ce4ec1825fa04466537c38282d2e640eedcf for example) and use in here, as well as most of their other programs, like so:

```nix
  env = {
    CRAFT_FONTS_DIR = "${craftFonts}";
    CRAFT_FONTS_REQUIRED = "1";
  };

  postInstall = ''
    [...]
    for lic in ${craftFonts}/fonts/*/OFL.txt; do
      install -Dm644 "$lic" "$docdir/OFL-$(basename "$(dirname "$lic")").txt"
    done
  '';
```

(code was AI generated with Qwen-2.8-27B)
