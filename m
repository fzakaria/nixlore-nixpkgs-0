From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Thu, 28 May 2026 09:25:28 +0000
Message-ID: <512018.c4562561126@nixpkgs.nixlore.dev>
In-Reply-To: <512018@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#issuecomment-4562561126
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't use remote sudo for rebuilds anymore, i decided root ssh with a hardware-backed key is more secure anyways. So can't really test that part.
> 
> I did however poke a bunch at `polkit-stdin-agent`, which is incredibly useful for testing polkit things (`run0`, `pkexec`, `systemd-run` and adjacent) in non-interactive VM tests. That alone is an incredible addition, valuable on its own. It may even make sense to backport that one...
> 
> I started a VM test on aarch64-linux, but that one is painfully slow on my underpowered builder.

These days I do remote run0 with https://codeberg.org/r-vdp/pam-fido-remote so there is no SSH key that can connect as root and both my normal SSH keys and the run0 privilege escalation require a fido token with local presence.
This also allowed me to not have any local passwords on my systems anymore, all auth is only pam u2f (or equivalent, like the module above) or a fido-backed SSH key.
