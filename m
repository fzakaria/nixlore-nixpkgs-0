From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-fonts: init at 0.1.0
Date: Sun, 18 Oct 2026 08:26:37 +0000
Message-ID: <572622.rc4306337129@nixpkgs.nixlore.dev>
In-Reply-To: <572622.rc4304439627@nixpkgs.nixlore.dev>
References: <572622@nixpkgs.nixlore.dev> <572622.rc4304439627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572622#discussion_r4306337129
X-GitHub-Login: drupol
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

> It is packaged separately because it's a dependency in most *craft projects and we usually want to avoid repeating ourselves.

That goes without saying.

> The use-case of the package is clearly explained in its description.

Fair enough. The thing is that it contains `fonts` in its name, and **was** using `installFonts`. Users might think this is a regular fonts package while it is not.

> I can think of 2 ways to address it

Yeah, I don't really see which option is a better fit. I would tend to make it as a regular font package (yeah, using the hook `installFonts`) so these fonts can be used everywhere, in any apps.
Once this is done, I would do the necessary changes to make it compliant with what Craft apps requires. Not the other way around.
