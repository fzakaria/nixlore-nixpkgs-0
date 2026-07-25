From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Sat, 25 Jul 2026 14:51:03 +0000
Message-ID: <537215.c5078927098@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-5078927098
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the 1.24012.9 push on a live NixOS install (x86_64-linux, GNOME Wayland):

- Build from the PR head (76c9e84) succeeds; the dynamic chunk resolution matched exactly one file, and the rebuilt `app.asar` carries the Nix store paths for both literals (1× `…/bin/virtiofsd`, 1× `…/FV/OVMF_CODE.fd`, zero residual `/usr/…` arrays).
- The FHS wrapper launches: `claude-desktop --version` → `1.24012.9`.
- Full GUI + Cowork VM smoke test to follow.

One point that got lost in the force-push: the `qemu_kvm` (hostCpuOnly) swap discussed upthread — `package.nix` still pulls full `qemu` in both `buildInputs` and the FHS `targetPkgs`. Fine as a follow-up too, if you'd rather keep this PR moving.
