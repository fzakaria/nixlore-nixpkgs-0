From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata-tray: init at 0.7.1
Date: Sat, 08 Nov 2025 12:01:26 +0000
Message-ID: <458994.rc2506875784@nixpkgs.nixlore.dev>
In-Reply-To: <458994.patch.708ffb66ab85@nixpkgs.nixlore.dev>
References: <458994@nixpkgs.nixlore.dev> <458994.patch.708ffb66ab85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458994#discussion_r2506875784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanata-tray/package.nix b/pkgs/by-name/ka/kanata-tray/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  ]
> +  ++ (lib.optionals stdenv.isLinux [
> +    libayatana-appindicator
> +    gtk3
> +  ]);
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/kanata-tray --set-default KANATA_TRAY_LOG_DIR /tmp --prefix PATH : $out/bin

We should not write possible sensitive logs into world readable/tmp. Why not use the xdg cache directory or similar?
