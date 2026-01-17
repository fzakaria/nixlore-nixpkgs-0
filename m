From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: remove default inhibitors and add release notes
Date: Sat, 17 Jan 2026 19:07:30 +0000
Message-ID: <476820.rc2701359843@nixpkgs.nixlore.dev>
In-Reply-To: <476820.patch.1baf74d00f64@nixpkgs.nixlore.dev>
References: <476820@nixpkgs.nixlore.dev> <476820.patch.1baf74d00f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476820#discussion_r2701359843
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -87,6 +87,8 @@
>    If your SQLite database is corrupted, the migration might fail and require [manual intervention](https://github.com/louislam/uptime-kuma/issues/5281).
>    See the [migration guide](https://github.com/louislam/uptime-kuma/wiki/Migration-From-v1-To-v2) for more information.
>  
> +- Switch inhibitors were introduced, which add a pre-switch check that compares a list of strings between the previous and the new generation, and refuses to switch into the new generation when there is a difference between the two lists. This allows to avoid switching into a system when for instance the systemd version changed by adding `config.systemd.package.version` to the switch inhibitors for your system. You can still forcefully switch into any generation by setting `NIXOS_NO_CHECK=1`.

The [type][1] of `system.switch.inhibitors` is `lib.types.listOf lib.types.pathInStore`.  The example `config.systemd.package.version` given here won't pass the type checking.

[1]: https://github.com/NixOS/nixpkgs/blob/c6bc89d9a6c8a11d65814692424da5a798fdfa5c/nixos/modules/system/activation/switchable-system.nix#L35
