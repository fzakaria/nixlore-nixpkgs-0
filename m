From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Mon, 09 Feb 2026 04:46:33 +0000
Message-ID: <488508.rc2780566899@nixpkgs.nixlore.dev>
In-Reply-To: <488508.patch.6e92ac9c5860@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.patch.6e92ac9c5860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2780566899
X-GitHub-Login: ElvishJerricco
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

I think this is broken. It looks like it does get set to `$out/lib/systemd/systemd` during the build this way, but that's not actually good. The main thing is `daemon-reexec`; it uses `SYSTEMD_BINARY_PATH` to know which binary to reexec into. We rely on this in `switch-to-configuration` to switch to the new version of systemd at runtime, but that only works if the path is `/run/current-system/...`. With it being hard coded to the current version's output path, it will just reexec the already-running version.

It's also a bit of a niche problem for systemd initrd, because `switch-root` will only pass systemd's state on if you don't provide it with an init arg and let it use `SYSTEMD_BINARY_PATH`. This will work when stage 1 and stage 2 are using the same systemd package, but that is not necessarily the case; you can set a different `boot.initrd.systemd.package`.

I do not think that this qualifies as "patches to improve usability, enable new features on NixOS or add entirely new features to systemd", because this is simply making upstream features work correctly on NixOS. The purpose of `daemon-reexec` is not to simply reexec the same binary; the purpose of that feature is to exec a new systemd binary. Due to the nature of NixOS, that can never happen if `SYSTEMD_BINARY_PATH` is fixed to the current build's output path.

Of course, probably the reality is that we should work with upstream to allow us to specify this binary as a CLI arg to `switch-root` and `daemon-reexec` and retain the same behavior (passing an arg to `switch-root` disables the state-passing behavior).
