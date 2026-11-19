From: "Zebradil" <Zebradil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: pass auth key to tailscale up as a file
Date: Thu, 19 Nov 2026 12:31:57 +0000
Message-ID: <589793.rc4628743383@nixpkgs.nixlore.dev>
In-Reply-To: <589793.rc4624296684@nixpkgs.nixlore.dev>
References: <589793@nixpkgs.nixlore.dev> <589793.rc4624296684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589793#discussion_r4628743383
X-GitHub-Login: Zebradil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -234,7 +236,10 @@ in
>                case "$state" in
>                  NeedsLogin|NeedsMachineAuth|Stopped)
>                    echo "Server needs authentication, sending auth key"
> -                  tailscale up --auth-key "$(cat ${cfg.authKeyFile})${params}" ${escapeShellArgs cfg.extraUpFlags}
> +                  # Hand the key over as a file, so it never appears in argv,
> +                  # where `ps` shows it and `tailscale up` echoes it on errors.
> +                  (umask 077; printf '%s%s' "$(<${escapeShellArg cfg.authKeyFile})" ${escapeShellArg params} >"$RUNTIME_DIRECTORY/auth-key")
> +                  tailscale up --auth-key "file:$RUNTIME_DIRECTORY/auth-key" ${escapeShellArgs cfg.extraUpFlags}

Yes, depending on the review outcome I'll rebase.
I created 3 separate PRs since the changes can be discussed and applied separately - each has its own value.
