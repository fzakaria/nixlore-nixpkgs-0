From: "kwinz" <kwinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnupg: agent broken regression from 25.05 to 25.11
Date: Sat, 29 Nov 2025 13:53:11 +0000
Message-ID: <465993.c3591693171@nixpkgs.nixlore.dev>
In-Reply-To: <465993@nixpkgs.nixlore.dev>
References: <465993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465993#issuecomment-3591693171
X-GitHub-Login: kwinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, sorry, @inthesquarehole . Like I said: I hadn't have time to collect logs or dig into this yet, but wanted to get out a bug report as quickly as possible. Here is more info:

With `25.05`:
````
~ $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.05 (Warbler), 25.05.20251110.c244830`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/y49qqnpqd04nkkanxrq1x637qa61ckpg-source`
````
````
sudo journalctl -n 500 | grep agent
Nov 29 14:15:16 nixos-myhost gpg-agent[4149]: gpg-agent (GnuPG) 2.4.8 starting in supervised mode.
Nov 29 14:15:16 nixos-myhost gpg-agent[4149]: using fd 3 for ssh socket (/run/user/1000/gnupg/S.gpg-agent.ssh)
Nov 29 14:15:16 nixos-myhost gpg-agent[4149]: using fd 4 for std socket (/run/user/1000/gnupg/S.gpg-agent)
Nov 29 14:15:16 nixos-myhost gpg-agent[4149]: listening on: std=4 extra=-1 browser=-1 ssh=3
Nov 29 14:16:42 nixos-myhost gpg-agent[4153]: scdaemon[4153]: DBG: prompting for pinpad entry '||Please unlock the card%0A%0A\x1eNumber\x1f: 0005 00005F98%0AHolder\x1f: '
Nov 29 14:16:49 nixos-myhost gpg-agent[4153]: scdaemon[4153]: DBG: dismiss pinpad entry prompt
````
````
myuser@nixos-myhost Sa 2025-11-29 14:17:43
~ $ pgrep -a agent
4149 /nix/store/15hn5gv0wrhldpsm6dryv2aff7bddgag-gnupg-2.4.8/bin/gpg-agent --supervised
````
````
~ $ gpg-agent --version
gpg-agent (GnuPG) 2.4.8
libgcrypt 1.10.3
Copyright (C) 2025 g10 Code GmbH
License GNU GPL-3.0-or-later <https://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
````

gpg-agent works with both ssh and also with PAM ssh-agent-auth with `security.pam.sshAgentAuth.enable = true;` and `security.pam.services.sudo.sshAgentAuth = true;`

However with `25.11` with the same config:
````
~ $ sudo journalctl -n 500 | grep agent
Nov 29 14:35:06 nixos-myhost systemd[2257]: Stopping GCR ssh-agent wrapper...
Nov 29 14:35:06 nixos-myhost systemd[2257]: Stopped GCR ssh-agent wrapper.
Nov 29 14:35:06 nixos-myhost systemd[2257]: Closed GCR ssh-agent wrapper.
Nov 29 14:35:06 nixos-myhost systemd[2257]: Closed GnuPG cryptographic agent (ssh-agent emulation).
Nov 29 14:35:06 nixos-myhost systemd[2257]: Closed GnuPG cryptographic agent and passphrase cache.
Nov 29 14:35:10 nixos-myhost sudo[4631]: pam_ssh_agent_auth: Failed Authentication: `myuser' as `myuser' using /etc/ssh/authorized_keys.d/%u
Nov 29 14:35:50 nixos-myhost systemd[3430]: Started GnuPG cryptographic agent and passphrase cache.
Nov 29 14:35:50 nixos-myhost gpg-agent[4712]: gpg-agent (GnuPG) 2.4.8 starting in supervised mode.
Nov 29 14:35:50 nixos-myhost gpg-agent[4712]: using fd 3 for std socket (/run/user/1000/gnupg/S.gpg-agent)
Nov 29 14:35:50 nixos-myhost gpg-agent[4712]: using fd 4 for ssh socket (/run/user/1000/gnupg/S.gpg-agent.ssh)
Nov 29 14:35:50 nixos-myhost gpg-agent[4712]: listening on: std=3 extra=-1 browser=-1 ssh=4
Nov 29 14:37:16 nixos-myhost gcr-ssh-agent[4634]: exiting on signal 15
Nov 29 14:37:27 nixos-myhost systemd[3430]: Started GCR ssh-agent wrapper.
myuser@nixos-myhost Sa 2025-11-29 14:37:36
````

`/etc/ssh/authorized_keys.d/myuser` exists, same as in 25.05.
```
~ $ cat /etc/ssh/authorized_keys.d/myuser 
ssh-rsa AAAAB3NzaC1yc2EAAAADAQAB[...]
```
````
~ $ pgrep -a agent                     
4712 /nix/store/0i1vlhh0ivpjc7dvxz77wr5csr9n9aak-gnupg-2.4.8/bin/gpg-agent --supervised
5003 /nix/store/1z1ir6il9angqfl1vvxsicdf4g9gld4a-gcr-4.4.0.1/libexec/gcr-ssh-agent --base-dir /run/user/1000/gcr
5007 /nix/store/hpvsf3db2q0ij33aw31n953gdkhlmwrg-openssh-10.2p1/bin/ssh-agent -D -a /run/user/1000/gcr/.ssh
````
````
~ $ gpg-agent --version
gpg-agent (GnuPG) 2.4.8
libgcrypt 1.11.2
Copyright (C) 2025 g10 Code GmbH
License GNU GPL-3.0-or-later <https://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
````

pgp-agent doesn't work for PAM sudo auth. and ssh doens't find any keys: `debug1: get_agent_identities: ssh_fetch_identitylist: agent contains no identities`.

However `$ gpg --card-status` does work.

One difference I noticed is that in 25.11 the openssh agent is also running additionally. However `programs.ssh.startAgent = false;` or `services.gnome.gnome-keyring.enable = lib.mkForce false;` didn't fix the issue. And if I kill the `gcr-ssh-agent` or `openssh` agent processes they get automatically restarted.

Can anybody else reproduce this regression?
