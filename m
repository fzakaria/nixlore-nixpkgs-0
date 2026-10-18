From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-fonts: init at 0.1.0
Date: Sun, 18 Oct 2026 06:58:59 +0000
Message-ID: <572622.rc4306091635@nixpkgs.nixlore.dev>
In-Reply-To: <572622.rc4304439627@nixpkgs.nixlore.dev>
References: <572622@nixpkgs.nixlore.dev> <572622.rc4304439627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572622#discussion_r4306091635
X-GitHub-Login: gaelj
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

It is packaged separately because it's a dependency in most *craft projects and we usually want to avoid repeating ourselves.

The use-case of the package is clearly explained in its description.

So in my opinion the package is fine without the install hook, but I can also understand @drupol 's concern of end-user friendliness. I can think of 2 ways to address it: either  werename the package to something like `craft-fonts-lib`. Or we could have preInstall populate both directory structures, so the package is compatible with craft apps and normal system fonts.
