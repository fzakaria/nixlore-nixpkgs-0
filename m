From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glasgow: 0-unstable-2025-12-22 -> 0-unstable-2025-07-25
Date: Sun, 26 Jul 2026 14:36:31 +0000
Message-ID: <542722.c5083932190@nixpkgs.nixlore.dev>
In-Reply-To: <542722@nixpkgs.nixlore.dev>
References: <542722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542722#issuecomment-5083932190
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I as a packager supposed to write this file, instead of setting these env vars in the wrapper?

Yes. The commented-out lines are meant as an informational example, not as specific versions required.

> Why would this be preferrable over the wrapper,

Normally (i.e. on non-Nix systems), the Glasgow CLI will call every tool (typically, three of them) with `--version`, extract the version, then read their binaries, then read all of their data files recursively, then stash all of that into Blake2s. It does this in order to make bitstream caching genuinely robust in virtually all[^fn1] conditions.

This work is completely redundant on Nix because this data is already baked into the Nix store paths. It also slows down the CLI by a non-trivial amount of time (as high as 0.5s on some systems).

> or baking in absolute paths somewhere?

The file is where you bake in the absolute paths. I'm not sure how I managed to fail to communicate that with the comment inside... (edit: I didn't notice your edit at first.)

My initial design involved the Nix packager (you) making a Python dict literal in the source code, but I was informed that the Nix build recipe would need to use Bash and awk or sed to cconstruct that, so I added a small parser to help with that.

[^fn1]: There is a case where the binary delegates some work to a shared library, and updating the shared library causes the bitstream to differ. This will currently poison the cache. Unfortunately I can't do much about it without shelling out to `objdump` or using `pyelftools` or somesuch, all of which are a pretty heavy addition to an already heavy system. You do hit this case in practice, but only really when working on the FPGA toolchain itself.
