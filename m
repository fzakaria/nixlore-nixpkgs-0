From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pkgs/development/compilers/llvm:_add_replacemen?= =?utf-8?q?t_entrypoint_using_mak=E2=80=A6?=
Date: Mon, 08 Sep 2025 16:22:15 +0000
Message-ID: <436350.c3267051297@nixpkgs.nixlore.dev>
In-Reply-To: <436350@nixpkgs.nixlore.dev>
References: <436350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436350#issuecomment-3267051297
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The big whitespace diff makes it hard to tell; is it just overriding the inputs so that the overrides only happen at the top level? If so it seems reasonable to me.

I've split it into two parts to make it easier to view and attempted to minimize the number of touched lines.

- use overrideScope 5f06b99683a29192d0213b051b4181be443bb5b1
  - clang-unwrapped: continue to filter out and reapply patch instead of dropping now that the scope issues are fixed, note this should be removed shortly
  - compiler-rt-libc: pass incorrect libllvm to compiler-rt-libc to avoid rebuilding
- nix fmt 1071572b1387d175753d516d1f3bbf2945ad3838

If it's possible to structure this so nixfmt doesn't want to indent everything further and avoid the reformat commit that would be nice, I couldn't figure it out.
