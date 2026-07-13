From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-se: 0.1.4 -> 0.2.1
Date: Mon, 13 Jul 2026 12:32:49 +0000
Message-ID: <539100.c4957974495@nixpkgs.nixlore.dev>
In-Reply-To: <539100@nixpkgs.nixlore.dev>
References: <539100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539100#issuecomment-4957974495
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also tested on `x86_64-linux` via OrbStack:

- environment: `nixos/nix:latest` Docker container on OrbStack, `linux/amd64` / `x86_64-linux`
- command: `nix-build -A age-plugin-se --no-out-link --option sandbox false --option filter-syscalls false`
- result: built `/nix/store/dyq3qxz6rcci6wavzi94l29sdv32jh6w-age-plugin-se-0.2.1`

Notes: `--option filter-syscalls false` was needed for the emulated `linux/amd64` container because Nix's seccomp setup failed under OrbStack emulation with `unable to load seccomp BPF program: Invalid argument`.

I updated the PR checklist to mark `x86_64-linux` as built.

AI disclosure: prepared with assistance from OpenAI Codex (GPT-5).
