From: "dtgagnon" <dtgagnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: Strips SSH_AUTH_SOCK from the environment passed to SSH
Date: Tue, 03 Mar 2026 04:33:53 +0000
Message-ID: <495798.c3988600521@nixpkgs.nixlore.dev>
In-Reply-To: <495798@nixpkgs.nixlore.dev>
References: <495798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495798#issuecomment-3988600521
X-GitHub-Login: dtgagnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also breaks `pam-rssh` (and `pam_ssh_agent_auth`) for sudo authentication on remote hosts.

My setup: `wheelNeedsPassword = lib.mkForce true` on the remote, with `security.pam.rssh` enabled and SSH agent forwarding via `ForwardAgent`. The intended flow is that `sudo` authenticates via the forwarded SSH agent key rather than a password — this worked on previous nixos-rebuild versions.

The `env -i` wrapper in `_remote_shell_script` strips `SSH_AUTH_SOCK` from the remote command's environment, so when `sudo` triggers the PAM stack, `pam_rssh`/`pam_ssh_agent_auth` can't locate the forwarded agent socket. sudo falls back to password auth, which fails with `a terminal is required to read the password`.

The `NIX_SSHOPTS="-o IdentityAgent=$SSH_AUTH_SOCK"` workaround from above fixes the SSH client side (passphrase caching), but doesn't help here — the problem is on the remote side where `env -i` runs before `sudo`.
