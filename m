From: "Cleboost" <Cleboost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-fonts: init at 0.1.0
Date: Sun, 18 Oct 2026 09:31:27 +0000
Message-ID: <572622.rc4306518956@nixpkgs.nixlore.dev>
In-Reply-To: <572622.rc4304439627@nixpkgs.nixlore.dev>
References: <572622@nixpkgs.nixlore.dev> <572622.rc4304439627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572622#discussion_r4306518956
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/craft-fonts/package.nix b/pkgs/by-name/cr/craft-fonts/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  nativeBuildInputs = [ installFonts ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    # ArtCraft build uses CRAFT_FONTS_DIR with upstream's fonts/ tree (not fontconfig paths).
> +    cp -r fonts $out/fonts

Do you think symlink can fix the prob?
I'v checked artcraft app, i didn't see any issue if we use symlink

```
env.CRAFT_FONTS_DIR = "${craft-fonts}";
...
for lic in ${craft-fonts}/fonts/*/OFL.txt; do
  install -Dm644 "$lic" ...
done
```
