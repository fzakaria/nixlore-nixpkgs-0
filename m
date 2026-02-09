From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Mon, 09 Feb 2026 05:18:17 +0000
Message-ID: <488508.rc2780647730@nixpkgs.nixlore.dev>
In-Reply-To: <488508.patch.6e92ac9c5860@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.patch.6e92ac9c5860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2780647730
X-GitHub-Login: ElvishJerricco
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

Probably the things we're doing this way are things we should ask for help on upstream.

I should say, about the commit message:

> This feature is hardly used. We should think of dropping it at some point.

Shutdown scripts are... kind of important. Maybe most people don't use them, but when you need them they are very important, especially in the `shutdownRamfs`.
