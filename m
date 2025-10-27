From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssh: terminal output broken with ControlPersist
Date: Mon, 27 Oct 2025 15:02:52 +0000
Message-ID: <456221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456221
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This describes the symptoms well: https://gitlab.archlinux.org/archlinux/packaging/packages/openssh/-/issues/20
It's an upstream bug apparently also present in our package, as I am hitting this on unstable (rev 6a08e6bb4e46ff7fcbb53d409b253f6bad8a28ce). To reproduce, set
```nix
   programs.ssh.extraConfig = ''
     ControlMaster auto
     ControlPersist 1m
     ControlPath ~/.ssh/sockets/socket-%r@%h:%p
   '';
```
and try to access any machine over ssh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456221
