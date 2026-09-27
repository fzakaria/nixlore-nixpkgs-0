From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuvio: init at 0.1.25-alpha
Date: Sun, 27 Sep 2026 14:31:01 +0000
Message-ID: <563138.rc4115710186@nixpkgs.nixlore.dev>
In-Reply-To: <563138.patch.6c250f6d7f39@nixpkgs.nixlore.dev>
References: <563138@nixpkgs.nixlore.dev> <563138.patch.6c250f6d7f39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563138#discussion_r4115710186
X-GitHub-Login: SuperSandro2000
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

Can this be worked around with inherit-argv0?
