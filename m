From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Sat, 23 Aug 2025 15:04:19 +0000
Message-ID: <436160.rc2296130894@nixpkgs.nixlore.dev>
In-Reply-To: <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2296130894
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +      Terminal=false
> +      Type=Application
> +      Categories=Network;GTK;
> +      StartupNotify=true
> +      EOF
> +
> +      substituteInPlace $out/share/applications/nmgui.desktop \
> +        --replace "/usr/bin/nmgui" "$out/bin/nmgui"

Absolute paths as `Exec=` is ill behaved, see #308324

Just use `Exec=nmgui`
