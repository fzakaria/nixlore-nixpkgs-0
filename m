From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Mon, 09 Feb 2026 12:55:53 +0000
Message-ID: <488508.rc2782489969@nixpkgs.nixlore.dev>
In-Reply-To: <488508.rc2780566899@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.rc2780566899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2782489969
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -745,9 +744,6 @@ stdenv.mkDerivation (finalAttrs: {
>      # that we don't use an obsolete/garbage-collected release agent.
>      "-USYSTEMD_CGROUP_AGENTS_PATH"
>      "-DSYSTEMD_CGROUP_AGENTS_PATH=\"/run/current-system/systemd/lib/systemd/systemd-cgroups-agent\""
> -
> -    "-USYSTEMD_BINARY_PATH"
> -    "-DSYSTEMD_BINARY_PATH=\"/run/current-system/systemd/lib/systemd/systemd\""

> We rely on this in switch-to-configuration to switch to the new version of systemd at runtime, but that only works if the path is /run/current-system/....

It doesn't look like this was ever intended, but I see the point.

> we should work with upstream

There is already an upstream issue: https://github.com/systemd/systemd/issues/38537
