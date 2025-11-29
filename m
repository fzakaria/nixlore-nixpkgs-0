From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noriskclient-launcher: init at 0.6.14
Date: Sat, 29 Nov 2025 23:46:26 +0000
Message-ID: <464650.rc2573253093@nixpkgs.nixlore.dev>
In-Reply-To: <464650.rc2572698648@nixpkgs.nixlore.dev>
References: <464650@nixpkgs.nixlore.dev> <464650.rc2572698648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464650#discussion_r2573253093
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix b/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    desktop-file-edit \
> +    --set-name "NoRiskClient Launcher" \
> +    --set-comment "Launcher for NoRiskClient" \
> +    --set-key="Categories" --set-value="Game" \
> +    --set-key="Keywords" --set-value="nrc;minecraft;mc;" \
> +    $out/share/applications/NoRisk\ Launcher.desktop
> +  '';

Same as the other comment, since modrinth does it like this too it should be fine.

For future reference though, from what I can tell it's much more common to use `desktopItem` instead of this (>600 packages vs 11) so that should probably be preferred.
