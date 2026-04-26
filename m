From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-desktop: marked supported on Darwin but dependency isn't
Date: Sun, 26 Apr 2026 19:22:57 +0000
Message-ID: <513758.c4322813383@nixpkgs.nixlore.dev>
In-Reply-To: <513758@nixpkgs.nixlore.dev>
References: <513758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513758#issuecomment-4322813383
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I overrode `electron-packager` to output a darwin package while on linux and it happily obliged (outside of a nix build, to test out what gets output):

```ShellSession
$ erd dist -L 2
     4096 B    ┌─ LICENSE
     4096 B    ├─ version
 15704064 B    ├─ LICENSES.chromium.html
516440064 B    ├─ desktop.app
532152320 B ┌─ desktop-darwin-x64
532152320 B dist
```

So I tried this (since it seems like one can just copy the appdir into `$out/Applications` for macos): https://github.com/dtomvan/nixpkgs/commit/6870742095fbaf5fba7a4aadf75ae92642e7f0d0

At least evals on my machine with:

```ShellSession
$ nix-build --expr 'with import ./. { system = "aarch64-darwin"; }; github-desktop'
these 2 derivations will be built:
  /nix/store/mbsaxj2wkmadhqlz19wfkwkj9r9bi48p-github-desktop.desktop.drv
  /nix/store/459kbci7lin9pz1vxmkanskgc80mzws1-github-desktop-3.5.8.drv
[...]
error: Cannot build '/nix/store/mbsaxj2wkmadhqlz19wfkwkj9r9bi48p-github-desktop.desktop.drv'.
       Reason: platform mismatch
       Required system: 'aarch64-darwin'
       Current system: 'x86_64-linux'
```

So I think that's ready for you to test. I hope it works 🤞🏼 

Could you try to build this with:

```ShellSession
$ nix --extra-experimental-features 'nix-command flakes' build -L --keep-failed github:dtomvan/nixpkgs/6870742095fbaf5fba7a4aadf75ae92642e7f0d0#github-desktop
(or git checkout 6870742095fbaf5fba7a4aadf75ae92642e7f0d0 if you happen to have nixpkgs cloned)
$ ./result/bin/github-desktop
```
