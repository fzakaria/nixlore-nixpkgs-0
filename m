From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/parallels-guest: fix prltoolsd on NixOS for Parallels 26+
Date: Wed, 29 Apr 2026 05:16:02 +0000
Message-ID: <513034.c4341006873@nixpkgs.nixlore.dev>
In-Reply-To: <513034@nixpkgs.nixlore.dev>
References: <513034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513034#issuecomment-4341006873
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed investigation and explanation! My NixOS VM is indeed NOT freshly created. I will create a fresh one later today to test it. 

> Regarding the suggestion to update the patching in prl-tools/package.nix: I'll look into that approach. The current fix creates /mnt/psf via systemd.tmpfiles in the NixOS module since that's where the path expectation lives — but if a patch at the prl-tools level is preferred, I can move it there.

I agree the directory creation to be implemented via `systemd.tmpfiles` as long as the permission is correctly set (5 for everyone seems too open for me but it is fine if this is Parallel's default behavior).

The patching at `prl-tools` level suggestion I made earlier was mainly for the addition of `pkgs.coreutils` and `pkgs.gnused` in `prltoolsd` definition - if this is caused by paths not being correctly patched in binary, it is recommended to patch the paths there.
