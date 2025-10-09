From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-lsp: 1.0.10 -> 1.1.0
Date: Thu, 09 Oct 2025 01:00:35 +0000
Message-ID: <446470.c3383688768@nixpkgs.nixlore.dev>
In-Reply-To: <446470@nixpkgs.nixlore.dev>
References: <446470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446470#issuecomment-3383688768
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was finally able to get this working!

There were two issues to solve. First, I had to patch the shebang in `dist/fish-lsp` to not use `/usr/bin/env node`. However, this file during at an intermediary step of the `yarn dev` build script. To resolve this, I run the first steps of `yarn dev` manually, then pause to patch the shebangs, and finally generate completions.

```
  yarn --offline run-s -sn sh:build-time build:all sh:relink
  patchShebangs dist/fish-lsp
  yarn --offline sh:build-completions
```

Of course, this is gross. I'd love to see a build script that combined the first few, but exclude building completions, so we don't have to rely on running every script individually.

The second issue was something I figured out from this message:

> To me, the error mentioned here actually looks like it is caused by using [out/cli.js](https://github.com/NixOS/nixpkgs/pull/446470/files#diff-0751d1f3a4863265cab9db83269c2c8a4773cb13e47b3fafdccd86c5ec7610f1R60) instead of one of the bundled locations. The out/ directory is now only used as an intermediate stage during the build process, to tree-shake the dependencies.

Great point. Rather than pointing at `cli.js`, we just point at the `dist/fish-lsp` file now.

While this is building and showing basic functionality, I think the fish completions still aren't working. From the logs, it looks like they're installing to the wrong directory:

```
$ fish ./scripts/build-completions.fish
  SUCCESS: Generated completions for fish-lsp in '/build/tmp.cVqnizqO3P/.config/fish/completions/fish-lsp.fish'
```

Taking a peek at the source, it looks like we should be able to resolve this by setting `$fish_complete_path`. I'll take a look at this next time I get a chance.
