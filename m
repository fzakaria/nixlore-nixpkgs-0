From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wpewebkit: init at 2.50.4
Date: Mon, 02 Feb 2026 15:33:27 +0000
Message-ID: <449108.rc2754942857@nixpkgs.nixlore.dev>
In-Reply-To: <449108.patch.b37091ea4b8a@nixpkgs.nixlore.dev>
References: <449108@nixpkgs.nixlore.dev> <449108.patch.b37091ea4b8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449108#discussion_r2754942857
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpewebkit/package.nix b/pkgs/by-name/wp/wpewebkit/package.nix
> @@ -0,0 +1,207 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "WPE WebKit port optimized for embedded devices";
> +    homepage = "https://wpewebkit.org";
> +    license = lib.licenses.bsd2;
> +    maintainers = with lib.maintainers; [ eval-exec ];
> +    platforms = with lib.platforms; linux ++ darwin;

The package claims to support Darwin platforms, but this appears incorrect. WPE WebKit is a Wayland-based port that requires Linux-specific dependencies:

1. Both libwpe and libwpe-fdo only support Linux (see pkgs/development/libraries/libwpe/default.nix:39 and pkgs/development/libraries/libwpe/fdo.nix:53)
2. The buildInputs include Linux-only dependencies: wayland (line 137), libdrm (line 115), libgbm (line 118), libseccomp (line 124), systemd (line 136), bubblewrap (line 103), and xdg-dbus-proxy (line 139)
3. The nativeBuildInputs include wayland-scanner and wayland-protocols (lines 94-95)

The platforms should be changed to only include Linux, similar to libwpe and libwpe-fdo. Additionally, the conditional Darwin-specific cctools dependency (lines 97-99) can be removed.
