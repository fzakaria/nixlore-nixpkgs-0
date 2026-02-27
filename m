From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sgx-psw: 2.25 -> 2.27; sgx-azure-dcap-client: 1.12.3 -> 1.13.0-pre0; nixos/aesmd: unbreak; sgx-sdk: drop
Date: Fri, 27 Feb 2026 15:07:55 +0000
Message-ID: <489368.c3973442478@nixpkgs.nixlore.dev>
In-Reply-To: <489368@nixpkgs.nixlore.dev>
References: <489368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489368#issuecomment-3973442478
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Updated the `aesmd` service to fix an issue and cleaned up some old OOT+DCAP compat stuff.

On our prod machines, `aesmd` would always fail the first time after boot, with logs like:
`XXX-copy-aesmd-data-files.sh[770]: chown: invalid user: 'aesmd:aesmd'`.
Everything would be fine after the next restart, but blocking boot for 15 seconds is definitely annoying.

It appears the issue was that we were trying to name the DynamicUser User and Group (aesmd/aesmd) during `ExecStartPre`, but systemd only creates these right before `ExecStart`. After playing around with the `ExecStartPre` script, I finally got it to work correctly. As a bonus, we can also re-add the RootDirectory/chroot hardening.

I've also cleaned out the config for the old out-of-tree isgx driver and the old DCAP driver. The kernel has had in-kernel SGX support since 5.11 (~2021/02).
