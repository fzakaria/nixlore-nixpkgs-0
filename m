From: "skissue" <skissue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit: 126 -> 127
Date: Mon, 22 Dec 2025 22:23:11 +0000
Message-ID: <473068.c3684393534@nixpkgs.nixlore.dev>
In-Reply-To: <473068@nixpkgs.nixlore.dev>
References: <473068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473068#issuecomment-3684393534
X-GitHub-Login: skissue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glancing over the changes and experimenting, it seems like the socket-activation part happens automatically via systemd. Things were broken for me because of `polkit-kde-authentication-agent-1` running in the background. After killing it and removing the SUID wrapper, `run0` was working, but `pkexec` was not. I suspect it may be an issue with not rebuilding every package.

Regardless, it seems that there are several packages that depend on the wrapper. I'm unsure what should be changed if the wrapper is dropped (apologies, I am not very familiar with polkit).

Output of `rg polkit-agent-helper-1`
```
pkgs/tools/networking/bitmask-vpn/default.nix
104:      --replace /usr/bin/lxpolkit /run/wrappers/bin/polkit-agent-helper-1 \

pkgs/by-name/co/cosmic-osd/package.nix
55:  env.POLKIT_AGENT_HELPER_1 = "/run/wrappers/bin/polkit-agent-helper-1";

pkgs/by-name/ne/networkmanager/package.nix
102:    "-Dpolkit_agent_helper_1=/run/wrappers/bin/polkit-agent-helper-1"

nixos/modules/security/polkit.nix
104:      polkit-agent-helper-1 = {
108:        source = "${cfg.package.out}/lib/polkit-1/polkit-agent-helper-1";

pkgs/by-name/so/soteria/package.nix
49:    export POLKIT_AGENT_HELPER_PATH="$(strings ${polkit.out}/lib/libpolkit-agent-1.so | grep "polkit-agent-helper-1")"
```
