From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Sun, 26 Jul 2026 23:11:04 +0000
Message-ID: <537215.c5085847746@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-5085847746
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@diwangs thanks for digging into this — you are right, and I'm withdrawing my earlier "the `buildFHSEnv` layer looks superfluous" point: it was an artifact of my own machine's configuration, not a property of the package.

Concretely: at runtime Claude Desktop fetches its managed Claude Code binary into `~/.config/Claude/claude-code/<ver>/claude` (plus a second copy under `claude-code-vm/<ver>/` for the Cowork VM path), and that binary is a plain glibc ELF:
```
$ file ~/.config/Claude/claude-code/2.1.219/claude
ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked,
interpreter /lib64/ld-linux-x86-64.so.2, for GNU/Linux 3.2.0, [...] not stripped
```
`PT_INTERP` is baked in, so neither `PATH` nor an rpath fixup reaches it — exactly your point. My non-FHS build only executes it because I run `programs.nix-ld.enable = true`, which makes `/lib64/ld-linux-x86-64.so.2` a symlink into the nix-ld store path; nothing a package can assume about its users. (I don't use desktop extensions, so I have no downloaded `uv` here, but the mechanism is identical.) So: `fhsenv` stays, and my LGTM on the current head is unchanged.

Heads-up for whoever merges: #545037 also adds an `ooonea` entry to `maintainers/maintainer-list.nix`, so whichever of the two lands second will need a trivial rebase.
