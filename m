From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/autossh: stopping the module is treated as an error
Date: Sat, 15 Nov 2025 14:59:38 +0000
Message-ID: <461931.c3536563851@nixpkgs.nixlore.dev>
In-Reply-To: <461931@nixpkgs.nixlore.dev>
References: <461931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461931#issuecomment-3536563851
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (I had a situation where a machine became unaccessible because systemd didn't start the service again, though I'm not sure that was caused by this issue)

ok that's unrelated: also with 6e330e7e3da44749f00f821dcfe1a5e58a50dbdd the service is stopped:

```
NIX_SSHOPTS="-p 2222" nixos-rebuild --flake .#bastion --use-remote-sudo --target-host raboof@localhost switch
nixos-rebuild: warning: --use-remote-sudo is deprecated, use --sudo instead
warning: Git tree '/home/aengelen/dev/eicas/bastion' is dirty
building the system configuration...
warning: Git tree '/home/aengelen/dev/eicas/bastion' is dirty
(raboof@localhost) Password: 
(raboof@localhost) Password: 
copying 4 paths...
copying path '/nix/store/h7dczwkk4zl0djg94lfnhpixxan5nlfw-unit-autossh-hetzner2.service' to 'ssh://raboof@localhost'...
copying path '/nix/store/i5ddx3ckcvazilbyzaxkaq0wbgzyxm2n-system-units' to 'ssh://raboof@localhost'...
copying path '/nix/store/fa6ci0hn1c0x842xgs9pp3y4fa8ssp6n-etc' to 'ssh://raboof@localhost'...
copying path '/nix/store/difkygdq2ckwjjcpy84rz7dlpmywv149-nixos-system-bastion-25.05.20251115.6e330e7' to 'ssh://raboof@localhost'...
Shared connection to localhost closed.
Shared connection to localhost closed.
stopping the following units: autossh-hetzner2.service
Shared connection to localhost closed.
warning: error(s) occurred while switching to the new configuration
```

... which then requires a reboot, even though the stop was now graceful:

```
Nov 15 15:53:42 bastion systemd[1]: Stopping AutoSSH session (hetzner2)...
Nov 15 15:53:42 bastion systemd[1]: autossh-hetzner2.service: Deactivated successfully.
Nov 15 15:53:42 bastion systemd[1]: Stopped AutoSSH session (hetzner2).
Nov 15 15:53:42 bastion systemd[1]: autossh-hetzner2.service: Consumed 862ms CPU time, 3.8M memory peak, 1.4M re>
-- Boot b353a012f369487cbcda9f502299e27d --
Nov 15 15:54:46 bastion systemd[1]: Started AutoSSH session (hetzner2).
```
