From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noriskclient-launcher: init at 0.6.14
Date: Sun, 30 Nov 2025 10:42:47 +0000
Message-ID: <464650.rc2573576771@nixpkgs.nixlore.dev>
In-Reply-To: <464650.rc2572698648@nixpkgs.nixlore.dev>
References: <464650@nixpkgs.nixlore.dev> <464650.rc2572698648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464650#discussion_r2573576771
X-GitHub-Login: Hythera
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

I did some testing and `desktop-file-utils` seems to be better in this case as the desktop files are already getting copied to the `$out` so `makeDesktopItem` would produce 2 desktop files 👍
