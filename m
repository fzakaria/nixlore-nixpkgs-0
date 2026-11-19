From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: pass auth key to tailscale up as a file
Date: Thu, 19 Nov 2026 04:23:32 +0000
Message-ID: <589793.rc4624296684@nixpkgs.nixlore.dev>
In-Reply-To: <589793.patch.ad0e93b35af6@nixpkgs.nixlore.dev>
References: <589793@nixpkgs.nixlore.dev> <589793.patch.ad0e93b35af6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589793#discussion_r4624296684
X-GitHub-Login: mfrw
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

Using a private `RuntimeDirectory` with a shell builtin keeps the key out of `argv`.  
One coordination item:
 This conflicts with #589794 on the same `tailscale up` - Please rebase/stack them while preserving the `file:` form.

Request other maintainers to please take a look as well.
