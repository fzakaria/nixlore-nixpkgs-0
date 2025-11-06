From: "beyertom" <beyertom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild switch with --target-host stuck at copying files
Date: Thu, 06 Nov 2025 21:55:59 +0000
Message-ID: <459273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459273
X-GitHub-Login: beyertom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all,

iam building locally the system for my remote server with the command: `nixos-rebuild switch --flake ~/projects/nixos-servers#hermodur --target-host "root@x.x.x.x"`

Unfortuneately the process is stuck during "copying files".

I executed the command with -vvv flags and this is the output:

```
debug1: Server accepts key: /home/tom/.ssh/id_ed25519 ED25519 SHA256:sORkGILxaA6JjS7ZqFHqQEABg/3I0mIMrdyqZId60Ko
Authenticated to x.x.x.x ([x.x.x.x]:22) using "publickey".
debug1: setting up multiplex master socket
debug1: channel 0: new mux listener [/tmp/nixos-rebuild.7G5cml/ssh-x.x.x.x] (inactive timeout: 0)
debug1: control_persist_detach: backgrounding master process
debug1: forking to background
debug1: Entering interactive session.
debug1: pledge: id
debug1: multiplexing control connection
debug1: channel 1: new mux-control [mux-control] (inactive timeout: 0)
debug1: channel 2: new session [client-session] (inactive timeout: 0)
debug1: client_input_global_request: rtype hostkeys-00@openssh.com want_reply 0
debug1: client_input_hostkeys: searching /home/tom/.ssh/known_hosts for x.x.x.x / (none)
debug1: client_input_hostkeys: no new or deprecated keys from server
debug1: Remote: /etc/ssh/authorized_keys.d/root:1: key options: agent-forwarding port-forwarding pty user-rc x11-forwarding
debug1: Remote: /etc/ssh/authorized_keys.d/root:1: key options: agent-forwarding port-forwarding pty user-rc x11-forwarding
debug1: Sending command: nix-store --serve --write
debug1: mux_client_request_session: master session id: 2
copying 0 paths...
starting pool of 15 threads
starting pool of 15 threads
killing process 41170
debug1: channel 1: free: mux-control, nchannels 3
$ ssh -o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.7G5cml/ssh-%n -o ControlPersist=60 -t root@x.x.x.x nix-env -p /nix/var/nix/profiles/system --set /nix/store/pfw8bn1scr0447nxpv4mvrhq2v5a3i3f-nixos-system-hermodur-25.05.20251104.ca534a7
debug1: multiplexing control connection
debug1: channel 1: new mux-control [mux-control] (inactive timeout: 0)
debug1: channel 3: new session [client-session] (inactive timeout: 0)
debug1: Sending command: nix-env -p /nix/var/nix/profiles/system --set /nix/store/pfw8bn1scr0447nxpv4mvrhq2v5a3i3f-nixos-system-hermodur-25.05.20251104.ca534a7
```

Can someone give me a hint in the right direction?

Thank you very much!

Cheers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/459273
