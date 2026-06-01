From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs/ssh: unable to use libykcs11.so or opensc-pkcs11.so since NixOS 26.05
Date: Mon, 01 Jun 2026 18:10:56 +0000
Message-ID: <526515.c4595251541@nixpkgs.nixlore.dev>
In-Reply-To: <526515@nixpkgs.nixlore.dev>
References: <526515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526515#issuecomment-4595251541
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried, but it seems that askpass is not executed:
```
$ export SSH_ASKPASS=$(nix-build '<nixpkgs>' -A lxqt.lxqt-openssh-askpass --no-out-link)/bin/lxqt-openssh-askpass
[...] nix log
$ export SSH_ASKPASS_REQUIRE=force
$ env | grep SSH_ASK
SSH_ASKPASS=/nix/store/vql6jrd39x1hvljpbl1wfbdgjddvdpj3-lxqt-openssh-askpass-2.4.0/bin/lxqt-openssh-askpass
SSH_ASKPASS_REQUIRE=force
$ ssh -v -I /nix/store/ak8bafnmvadbfc4k2i2v08bfx6p1p0r5-opensc-0.27.1/lib/opensc-pkcs11.so server
debug1: OpenSSH_10.3p1, OpenSSL 3.6.2 7 Apr 2026
[...] same output
debug1: Will attempt key: PIV AUTH pubkey ECDSA SHA256:redacted token
debug1: Will attempt key: /home/user/.ssh/id_rsa 
debug1: Will attempt key: /home/user/.ssh/id_ecdsa 
debug1: Will attempt key: /home/user/.ssh/id_ecdsa_sk 
debug1: Will attempt key: /home/user/.ssh/id_ed25519
debug1: Will attempt key: /home/user/.ssh/id_ed25519_sk 
debug1: Offering public key: PIV AUTH pubkey ECDSA SHA256:redacted token
debug1: Authentications that can continue: publickey
debug1: Trying private key: /home/user/.ssh/id_rsa
debug1: Trying private key: /home/user/.ssh/id_ecdsa
debug1: Trying private key: /home/user/.ssh/id_ecdsa_sk
debug1: Trying private key: /home/user/.ssh/id_ed25519
debug1: Trying private key: /home/user/.ssh/id_ed25519_sk
debug1: No more authentication methods to try.
user@192.168.1.2: Permission denied (publickey).
```
I also tried with and without `programs.ssh.enableAskPassword = true;` enabled, but no changes.
