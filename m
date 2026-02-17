From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twinejs: init at 2.11.1
Date: Tue, 17 Feb 2026 19:24:44 +0000
Message-ID: <478865.rc2818693698@nixpkgs.nixlore.dev>
In-Reply-To: <478865.patch.c73a67fbd468@nixpkgs.nixlore.dev>
References: <478865@nixpkgs.nixlore.dev> <478865.patch.c73a67fbd468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478865#discussion_r2818693698
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tw/twinejs/package.nix b/pkgs/by-name/tw/twinejs/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    makeWrapper ${electron}/bin/electron $out/bin/twinejs \
> +      --add-flags $out/share/twinejs/app.asar \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-wayland-ime=true --wayland-text-input-version=3}}" \
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          glib  # required to move items to trash (e.g. when deleting a story)

```suggestion
          glib # `gio` is required to move items to trash (e.g. when deleting a story)
```
