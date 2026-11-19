From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: keep declared prefs when autoconnect logs in again
Date: Thu, 19 Nov 2026 04:26:19 +0000
Message-ID: <589794.rc4624312895@nixpkgs.nixlore.dev>
In-Reply-To: <589794.patch.0a49f95e7f41@nixpkgs.nixlore.dev>
References: <589794@nixpkgs.nixlore.dev> <589794.patch.0a49f95e7f41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589794#discussion_r4624312895
X-GitHub-Login: mfrw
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

`--reset` resets every unspecified preference, not merely the preferences causing the login failure IMO. This silently drops unmanaged settings, including a manually configured `--operator` and `relayServerPort` when configured as `null`, despite the option promising to leave it unmanaged. Please preserve existing preferences, or make this reset behaviour explicit/opt-in and document the compatibility impact in a NixOS release note.
