From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: remove default inhibitors and add release notes
Date: Sun, 04 Jan 2026 14:32:52 +0000
Message-ID: <476820.rc2659707138@nixpkgs.nixlore.dev>
In-Reply-To: <476820.patch.1baf74d00f64@nixpkgs.nixlore.dev>
References: <476820@nixpkgs.nixlore.dev> <476820.patch.1baf74d00f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476820#discussion_r2659707138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -87,6 +87,8 @@
>    If your SQLite database is corrupted, the migration might fail and require [manual intervention](https://github.com/louislam/uptime-kuma/issues/5281).
>    See the [migration guide](https://github.com/louislam/uptime-kuma/wiki/Migration-From-v1-To-v2) for more information.
>  
> +- Switch inhibitors were introduced, which add a pre-switch check that compares a list of strings between the previous and the new generation, and refuses to switch into the new generation when there is a difference between the two lists. This allows to avoid switching into a system when for instance the systemd version changed by adding `config.systemd.package.version` to the switch inhibitors for your system. You can still forcefully switch into any generation by setting `NIXOS_NO_CHECK=1`.

Note for another PR: Maybe it is worth to make an extra env to only skip this check. I think right now any pre switch checks after this one would be silently ignored, if this one fails and then all are skipped.

Or am I totally missing something?
