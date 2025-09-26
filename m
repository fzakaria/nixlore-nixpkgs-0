From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] session-desktop: build from source
Date: Fri, 26 Sep 2025 17:44:50 +0000
Message-ID: <445474.rc2383066118@nixpkgs.nixlore.dev>
In-Reply-To: <445474.patch.42363e5193eb@nixpkgs.nixlore.dev>
References: <445474@nixpkgs.nixlore.dev> <445474.patch.42363e5193eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445474#discussion_r2383066118
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/session-desktop/package.nix b/pkgs/by-name/se/session-desktop/package.nix
> @@ -1,67 +1,412 @@
> [...]
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    mkdir -p $out/Applications/Session.app/Contents/{MacOS,Resources}
> +    ln -s $out/bin/session-desktop $out/Applications/Session.app/Contents/MacOS/Session
> +    install -Dm644 build/icon-mac.icns $out/Applications/Session.app/Contents/Resources/icon.icns
> +    install -Dm644 ${
> +      # Adapted from the dmg package from upstream.
> +      replaceVars ./Info.plist { inherit (finalAttrs) version; }

Can we maybe link that?
