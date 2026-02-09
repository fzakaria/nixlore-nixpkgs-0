From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Mon, 09 Feb 2026 04:55:06 +0000
Message-ID: <488508.rc2780586299@nixpkgs.nixlore.dev>
In-Reply-To: <488508.patch.6e92ac9c5860@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.patch.6e92ac9c5860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2780586299
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -738,12 +738,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      "-UPOLKIT_AGENT_BINARY_PATH"
>      "-DPOLKIT_AGENT_BINARY_PATH=\"/run/current-system/sw/bin/pkttyagent\""
> -
> -    # Set the release_agent on /sys/fs/cgroup/systemd to the
> -    # currently running systemd (/run/current-system/systemd) so
> -    # that we don't use an obsolete/garbage-collected release agent.
> -    "-USYSTEMD_CGROUP_AGENTS_PATH"
> -    "-DSYSTEMD_CGROUP_AGENTS_PATH=\"/run/current-system/systemd/lib/systemd/systemd-cgroups-agent\""

(I'll note that unlike `SYSTEMD_BINARY_PATH`, removing this one does make sense because it doesn't exist in systemd anymore :P)
