From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpc: add Darwin support
Date: Sat, 17 Oct 2026 12:29:05 +0000
Message-ID: <523511.c6233884611@nixpkgs.nixlore.dev>
In-Reply-To: <523511@nixpkgs.nixlore.dev>
References: <523511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523511#issuecomment-6233884611
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow the current version in nixpkgs has been flip flopping between working and not working :sweat_smile:

https://hydra.nixos.org/job/nixpkgs/staging-next/ultrastardx.aarch64-darwin

By the comments in the code, `export SYSROOTPATH="$SDKROOT"` would fix that specific problem, which I tested and can confirm it works.

Also, is there a specific reason for you to be upgrading fpc to a release candidate? Is there a particular commit you need?

Anyway, this seems to still break a lot of stuff on linux:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523511 --additional-package ultrastardx`
Commit: `1213f492fff2f5b690572385fe29a258a28b644b`

---
### `x86_64-linux`

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ❌ 14 packages failed to build:

- cudatext (cudatext-qt)
- ddrescueview
- cudatext-gtk
- doublecmd
- heidisql
- lazarus
- lazarus-qt5
- lazarus-qt6
- lazpaint
- peazip
- tomboy-ng
- transgui
- xidel
- goverlay

  ✅ 8 packages built:

- deskew
- dolbybcsoftwaredecode
- fpc
- hedgewars
- nixpkgs-manual
- opensoldat
- ultrastardx
- diffoscope

---

Error logs: `x86_64-linux`

lazarus
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/4wywwqgbkq477aj40sf056q2yknhz4sy-lazarus-4.8-0.tar.gz
source root is lazarus
setting SOURCE_DATE_EPOCH to timestamp 1780814021 of file &quot;lazarus/docs/chm/user.chm&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
tar: /nix/store/645j47g6ra658xzkz8bqdiij3flgspd0-source: Cannot read: Is a directory
tar: At beginning of tape, quitting now
tar: Error is not recoverable: exiting now</pre>

lazarus-qt5
<pre>Running phase: qtPreHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtPreHook&quot; }
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/4wywwqgbkq477aj40sf056q2yknhz4sy-lazarus-4.8-0.tar.gz
source root is lazarus
setting SOURCE_DATE_EPOCH to timestamp 1780814021 of file &quot;lazarus/docs/chm/user.chm&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
tar: /nix/store/645j47g6ra658xzkz8bqdiij3flgspd0-source: Cannot read: Is a directory
tar: At beginning of tape, quitting now
tar: Error is not recoverable: exiting now</pre>

xidel
<pre>tests/zorbajsoniq/download.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/sh&quot;
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
-- Building...
Free Pascal Compiler version 3.2.4-rc2 [1980/01/01] for x86_64
Copyright (c) 1993-2026 by Florian Klaempfl and others
Target OS: Linux for x86-64
Compiling xidel.pas
Compiling ./internettools/internet/internetaccess.pas
Compiling ./internettools/data/bbutils.pas
bbutils.pas(963,46) Error: Identifier not found &quot;TStringHelper&quot;
bbutils.pas(963,46) Error: class type expected, but got &quot;&lt;erroneous type&gt;&quot;
bbutils.pas(1276,1) Fatal: There were 2 errors compiling module, stopping
Fatal: Compilation aborted
Error: /nix/store/mjrq9g84dwqpm3cvyshj603y13xgjzl8-fpc-3.2.4-rc2/bin/ppcx64 returned an error exitcode</pre>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523511 --additional-package ultrastardx --skip-package diffoscope --skip-package xidel`
Commit: `1213f492fff2f5b690572385fe29a258a28b644b`

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- deskew

  ✅ 4 packages built:

- dolbybcsoftwaredecode
- fpc
- ultrastardx
- nixpkgs-manual
