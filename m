From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: fix hash
Date: Tue, 03 Nov 2026 14:56:17 +0000
Message-ID: <582675.c6607097199@nixpkgs.nixlore.dev>
In-Reply-To: <582675@nixpkgs.nixlore.dev>
References: <582675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582675#issuecomment-6607097199
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bun install` started filtering optional dependencies by the host libc in 1.4.4. With the current flags, Linux skips most non-glibc variants, while Darwin installs all of them. The tree is no longer host-independent, so one `outputHash` cannot match both.

Timeline: #581607 (opencode 2.2.1 -> 2.2.5) set `sha256-xfOVcw1+waLVNhFDwzOtzxrUSQEogvn88YomydOlhwc=` when nixpkgs still had bun 1.4.2, before the libc filter existed. #577354 moved bun to 1.4.4 a few hours later, which changed the installed tree.

Evidence:

- x86_64-linux, bun 1.4.4, current flags: `sha256-prx9dX7kUvs/E3zopkaPk5LXh3xJAy5sZeum/W8L7cA=`, the hash in this PR, reproduced by @Sejder.
- x86_64-linux, bun 1.4.4, `--libc="*"`: `sha256-dIveiaiPFGSItwLyeMuPDxTE9gpvvnlTCB/+nG24qCc=`, exactly the hash @maximizeIT reported from aarch64-darwin in #582673.

The Darwin build already produces the same tree as Linux with `--libc="*"`. Forcing the flag on Linux restores a host-independent tree. On Darwin it should not change the tree, since the unmodified build already matches this hash.

Suggested change:

```diff
           --frozen-lockfile \
           --ignore-scripts \
+          --libc="*" \
           --no-progress \
           --os="*"
...
-      outputHash = "sha256-prx9dX7kUvs/E3zopkaPk5LXh3xJAy5sZeum/W8L7cA=";
+      outputHash = "sha256-dIveiaiPFGSItwLyeMuPDxTE9gpvvnlTCB/+nG24qCc=";
```

I verified `dIve` with a clean bun 1.4.4 install using `--libc="*"`: 120 musl paths, 430 darwin paths, 440 win32 paths, no `.exe` files. This keeps the single-hash design, so no per-platform hashes are needed.

In current nixpkgs master, opencode is the only `bun.lock` with `libc` metadata, so no other bun fixed-output derivation needs this flag today.
