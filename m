From: "zoechi" <zoechi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: Strips SSH_AUTH_SOCK from the environment passed to SSH
Date: Mon, 02 Mar 2026 19:58:55 +0000
Message-ID: <495798.c3986596906@nixpkgs.nixlore.dev>
In-Reply-To: <495798@nixpkgs.nixlore.dev>
References: <495798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495798#issuecomment-3986596906
X-GitHub-Login: zoechi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had to add `-o ProxyCommand=none`

```
NIX_SSHOPTS="-o IdentityAgent=$SSH_AUTH_SOCK -o ProxyCommand=none" nixos-rebuild switch --target-host ...
```
This seems to be caused by the `Include` in `/etc/ssh/ssh_config`

```
# See systemd-ssh-proxy(1)
Include /nix/store/wxyn8d3m8g4fnn6xazinjwhzhzdg6wib-systemd-259/lib/systemd/ssh_config.d/20-systemd-ssh-proxy.conf
```
I can't claim to understand what's going on. claude-code led to that solution/workaround.
