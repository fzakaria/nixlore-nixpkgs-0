From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscreen: init at 1.1.0
Date: Tue, 27 Jan 2026 15:40:47 +0000
Message-ID: <483633.rc2732626783@nixpkgs.nixlore.dev>
In-Reply-To: <483633.patch.5b2d48f1a1c9@nixpkgs.nixlore.dev>
References: <483633@nixpkgs.nixlore.dev> <483633.patch.5b2d48f1a1c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483633#discussion_r2732626783
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscreen/package.nix b/pkgs/by-name/op/openscreen/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +      install -Dm644 icons/icons/png/512x512.png $out/share/icons/hicolor/512x512/apps/openscreen.png
> +    ''}
> +
> +    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      mkdir -p $out/Applications
> +      cp -r release/*/mac*/"Openscreen.app" $out/Applications/
> +      makeWrapper "$out/Applications/Openscreen.app/Contents/MacOS/Openscreen" $out/bin/openscreen

Nitpick: on macOS cp uses capital R and remove extra quotes.

Also why use makeWrapper here?

```suggestion
      cp -R release/*/mac*/Openscreen.app $out/Applications/
      makeWrapper $out/Applications/Openscreen.app/Contents/MacOS/Openscreen $out/bin/openscreen
```
