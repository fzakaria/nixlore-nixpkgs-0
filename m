From: "Zebradil" <Zebradil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: keep declared prefs when autoconnect logs in again
Date: Thu, 19 Nov 2026 12:28:13 +0000
Message-ID: <589794.rc4628701734@nixpkgs.nixlore.dev>
In-Reply-To: <589794.rc4624312895@nixpkgs.nixlore.dev>
References: <589794@nixpkgs.nixlore.dev> <589794.rc4624312895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589794#discussion_r4628701734
X-GitHub-Login: Zebradil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -234,7 +239,11 @@ in
>                case "$state" in
>                  NeedsLogin|NeedsMachineAuth|Stopped)
>                    echo "Server needs authentication, sending auth key"
> -                  tailscale up --auth-key "$(cat ${cfg.authKeyFile})${params}" ${escapeShellArgs cfg.extraUpFlags}
> +                  # --reset: `up` refuses to run unless it mentions every non-default
> +                  # pref, including those applied by tailscaled-set. The reset drops
> +                  # them, so apply them again: tailscaled-set may already have run.
> +                  tailscale up --reset --auth-key "$(cat ${cfg.authKeyFile})${params}" ${escapeShellArgs cfg.extraUpFlags}

Thanks for the review.

Agreed, supplying `--reset` by default silently wipes out not settings not declared in the module.

What changed:

- Removed `--reset` from the default `up` flags and documented how to enable it in `extraUpFlags`.
- *`tailscale set` still runs right after `up`*, so any settings declared in NixOS survive login either way.

It's a bit more complicated with `relayServerPort=null`.

This is a separate, pre-existing issue that also affects `master`: when `tailscale up --auth-key` logs in a new or deleted node, Tailscale rebuilds preferences strictly from `up` flags, resetting `set`-only options (like `relay-server-port` and `auto-update`) to their defaults.
Declared options get re-applied by the subsequent `tailscale set` step.
Preserving unmanaged `set`-only settings across logins would need its own change.

Verified:

- Tested on a host with `extraUpFlags = [ "--reset" ]` and manually set `--operator` and `--relay-server-port`.
- After deleting the node, autoconnect logged back in, cleared those unmanaged settings as documented, and restored `extraSetFlags` (`--accept-dns=false`).
