From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Mon, 09 Feb 2026 20:42:04 +0000
Message-ID: <488508.rc2784436059@nixpkgs.nixlore.dev>
In-Reply-To: <488508.rc2780647730@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.rc2780647730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2784436059
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -726,14 +725,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      # Can't say ${polkit.bin}/bin/pkttyagent here because that would
>      # lead to a cyclic dependency.
>      "-UPOLKIT_AGENT_BINARY_PATH"
>      "-DPOLKIT_AGENT_BINARY_PATH=\"/run/current-system/sw/bin/pkttyagent\""
> +
> +    # This path is not exposed via meson
> +    "-USYSTEM_SHUTDOWN_PATH"
> +    "-DSYSTEM_SHUTDOWN_PATH=\"/etc/systemd/system-shutdown\""

Done
