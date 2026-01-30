From: "drafolin" <drafolin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tonearm: init at 1.1.0
Date: Fri, 30 Jan 2026 17:44:40 +0000
Message-ID: <482825.rc2747328522@nixpkgs.nixlore.dev>
In-Reply-To: <482825.rc2746889002@nixpkgs.nixlore.dev>
References: <482825@nixpkgs.nixlore.dev> <482825.rc2746889002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482825#discussion_r2747328522
X-GitHub-Login: drafolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tonearm/package.nix b/pkgs/by-name/to/tonearm/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +      --prefix GST_PLUGIN_PATH : "$GST_PLUGIN_SYSTEM_PATH_1_0" \
> +      --set-default PUREGOTK_LIB_FOLDER ${libraryPath}/lib \
> +      ''${gappsWrapperArgs[@]}
> +    install -Dm644 internal/icons/hicolor/scalable/apps/dev.dergs.Tonearm.svg -t $out/share/icons/hicolor/scalable/apps
> +    install -Dm644 internal/icons/hicolor/128x128/apps/dev.dergs.Tonearm.png -t $out/share/icons/hicolor/128x128/apps
> +    install -Dm644 internal/icons/hicolor/symbolic/apps/dev.dergs.Tonearm-symbolic.svg -t $out/share/icons/hicolor/symbolic/apps
> +    install -Dm644 internal/settings/dev.dergs.Tonearm.gschema.xml -t $out/share/glib-2.0/schemas
> +    glib-compile-schemas $out/share/glib-2.0/schemas

if i remove it, then run `nix build .#tonearm` then `./result/bin/tonearm`, I will get the following output:
```
(process:245038): GLib-GIO-ERROR **: 18:42:52.404: Settings schema 'dev.dergs.Tonearm.player' is not installed
SIGTRAP: trace trap
PC=0x7fee1c9db593 m=0 sigcode=128
signal arrived during cgo execution
```

and indeed, by running `ls ./result/share/gsettings-schemas/tonearm-1.0.1/glib-2.0/schemas/`, I don't see `dev.dergs.Tonearm.gschema.xml` (which i do when the line is present)

EDIT: Missed the gobject-introspection part. Will try with that
