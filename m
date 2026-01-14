From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: add Language setting
Date: Wed, 14 Jan 2026 01:18:13 +0000
Message-ID: <479753.rc2688613963@nixpkgs.nixlore.dev>
In-Reply-To: <479753.patch.5484f7c728c2@nixpkgs.nixlore.dev>
References: <479753@nixpkgs.nixlore.dev> <479753.patch.5484f7c728c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479753#discussion_r2688613963
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -231,6 +233,7 @@ stdenv.mkDerivation (finalAttrs: {
>      makeWrapper '${lib.getExe electron}' "$out/bin/signal-desktop" \
>        --add-flags "$out/share/signal-desktop/app.asar" \
>        --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
> +      ${if applicationLanguage != "" then "--set-default LANGUAGE ${applicationLanguage}" else ""} \

Can you try this? I tried run it and the unmodified signal-desktop on master in a GNOME VM, but the window doesn't open probably becuase I have software rendering, I see a few GPU errors.

Make sure you have set `i18n.defaultLocale = "nl_NL.UTF-8";` (this sets `LANG` variable and probably others) in your NixOS configuration, if you did it only now, you may need to reboot or restart your graphical session.
```suggestion
      --run "export LANGUAGE=\"\''${LANGUAGE:-\$LANG}\"" \
```
