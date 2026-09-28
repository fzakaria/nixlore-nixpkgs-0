From: "SUBHAM-ROY" <SUBHAM-ROY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuvio: init at 0.1.25-alpha
Date: Mon, 28 Sep 2026 00:37:05 +0000
Message-ID: <563138.rc4117645433@nixpkgs.nixlore.dev>
In-Reply-To: <563138.rc4115710186@nixpkgs.nixlore.dev>
References: <563138@nixpkgs.nixlore.dev> <563138.rc4115710186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563138#discussion_r4117645433
X-GitHub-Login: SUBHAM-ROY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuvio/package.nix b/pkgs/by-name/nu/nuvio/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +
> +    cp --recursive composeApp/build/compose/binaries/main-release/app/Nuvio $out
> +
> +    mkdir -p $out/share/icons/hicolor/512x512/apps
> +    ln -s $out/bin/Nuvio $out/bin/nuvio
> +    install -D --mode=0644 $out/lib/Nuvio.png $out/share/icons/hicolor/512x512/apps/nuvio.png
> +    # The wrapper renames the launcher to .Nuvio-wrapped, and the jpackage
> +    # launcher derives its .cfg name from its own file name — link it back.

Tried it — jpackage derives the cfg name from the launcher's own filename, not argv[0]. With .Nuvio-wrapped.cfg removed it fails with `Error opening ".../lib/app/.Nuvio-wrapped.cfg"` regardless of what argv[0] is, so --inherit-argv0 doesn't help here.
The alternatives are keeping the one-line symlink (what I did) or not wrapping the launcher at all (dontWrapGApps + a manual makeWrapper), which means hand-rolling the GTK/WebKit env that the hook provides. So probably just better to keep this as is ?
