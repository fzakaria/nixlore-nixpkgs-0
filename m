From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: fix build on x86_64-darwin
Date: Wed, 01 Apr 2026 07:34:15 +0000
Message-ID: <505541.c4168141578@nixpkgs.nixlore.dev>
In-Reply-To: <505541@nixpkgs.nixlore.dev>
References: <505541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505541#issuecomment-4168141578
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505541`
Commit: `3afdf6e886d31957a5aa690b533b261568e522d1`

---
### `x86_64-darwin`

  :fast_forward: 18 packages marked as broken and skipped:

- cb2bib
- goldendict
- libsForQt5.qt5.qtwebkit
- libsForQt5.qt5.qtwebkit.dev
- libsForQt5.qtwebkit
- libsForQt5.qtwebkit.dev
- plasma5Packages.qt5.qtwebkit
- plasma5Packages.qt5.qtwebkit.dev
- plasma5Packages.qtwebkit
- plasma5Packages.qtwebkit.dev
- python313Packages.pyqt5-webkit
- python313Packages.pyqt5-webkit.dev
- python313Packages.pyqt5-webkit.dist
- python314Packages.pyqt5-webkit
- python314Packages.pyqt5-webkit.dev
- python314Packages.pyqt5-webkit.dist
- qt5.qtwebkit
- qt5.qtwebkit.dev

  :x: 5 packages failed to build:

- go-away
- nrpl
- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim

  :white_check_mark: 29 packages built:

- auto-editor
- base45
- c2nim
- chawan
- ddd
- emocli
- gdb
- gdb-dashboard
- gdbHostCpuOnly
- gdbgui
- gdbgui.dist
- gef
- hottext
- min
- nim (nim-2_2, nim2)
- nim1 (nim-1_0)
- nim-2_0
- nim-atlas
- nim_builder
- nim_lk
- nimble
- nimlangserver
- nimlsp
- nitter
- nph
- promexplorer
- snekim
- tinygo
- tridactyl-native

---

Error logs: `x86_64-darwin`

go-away
<pre>lib/policy/network.go
lib/policy/policy.go
lib/policy/rule.go
lib/policy/state.go
lib/settings/backend.go
lib/settings/bind.go
lib/settings/settings.go
lib/settings/strings.go
utils/cache.go
utils/cookie.go
utils/decaymap.go
utils/dnsbl.go
utils/fingerprint.go
utils/http.go
utils/radb.go
utils/strings.go
utils/tagfetcher.go
utils/unix.go
utils/inline/hex.go
utils/inline/mime.go</pre>

---
### `aarch64-darwin`

  :fast_forward: 18 packages marked as broken and skipped:

- cb2bib
- goldendict
- libsForQt5.qt5.qtwebkit
- libsForQt5.qt5.qtwebkit.dev
- libsForQt5.qtwebkit
- libsForQt5.qtwebkit.dev
- plasma5Packages.qt5.qtwebkit
- plasma5Packages.qt5.qtwebkit.dev
- plasma5Packages.qtwebkit
- plasma5Packages.qtwebkit.dev
- python313Packages.pyqt5-webkit
- python313Packages.pyqt5-webkit.dev
- python313Packages.pyqt5-webkit.dist
- python314Packages.pyqt5-webkit
- python314Packages.pyqt5-webkit.dev
- python314Packages.pyqt5-webkit.dist
- qt5.qtwebkit
- qt5.qtwebkit.dev

  :white_check_mark: 8 packages built:

- ddd
- gdb
- gdb-dashboard
- gdbHostCpuOnly
- gdbgui
- gdbgui.dist
- gef
- vscode-extensions.ms-vscode.cpptools

---

It seems `nrpl` and `go-away` has another problem.
```console
> hydra-check gdb --arch x86_64-darwin --channel nixpkgs-unstable
Build Status for gdb.x86_64-darwin on jobset nixpkgs/unstable
https://hydra.nixos.org/job/nixpkgs/unstable/gdb.x86_64-darwin
✖ (Failed)  gdb-17.1  2026-03-23  https://hydra.nixos.org/build/324469056
✖ (Failed)  gdb-17.1  2026-02-24  https://hydra.nixos.org/build/322290627
✖ (Failed)  gdb-17.1  2026-02-05  https://hydra.nixos.org/build/319904422
✔           gdb-16.3  2025-12-31  https://hydra.nixos.org/build/317994003
✔           gdb-16.3  2025-11-24  https://hydra.nixos.org/build/314332135
✔           gdb-16.3  2025-11-14  https://hydra.nixos.org/build/313321934
✔           gdb-16.3  2025-10-22  https://hydra.nixos.org/build/310545840
✔           gdb-16.3  2025-10-07  https://hydra.nixos.org/build/308978096
✔           gdb-16.3  2025-09-11  https://hydra.nixos.org/build/307090282
✔           gdb-16.3  2025-08-24  https://hydra.nixos.org/build/305752838

> hydra-check nrpl --arch x86_64-darwin --channel nixpkgs-unstable
Build Status for nrpl.x86_64-darwin on jobset nixpkgs/unstable
https://hydra.nixos.org/job/nixpkgs/unstable/nrpl.x86_64-darwin
✖ (Dependency failed)  nrpl-20150522  2026-03-26  https://hydra.nixos.org/build/324541787
✖ (Dependency failed)  nrpl-20150522  2026-02-24  https://hydra.nixos.org/build/322362809
✖ (Dependency failed)  nrpl-20150522  2026-02-05  https://hydra.nixos.org/build/319976208
✖ (Dependency failed)  nrpl-20150522  2026-01-11  https://hydra.nixos.org/build/318066541
✖ (Dependency failed)  nrpl-20150522  2025-11-24  https://hydra.nixos.org/build/314404150
✖ (Dependency failed)  nrpl-20150522  2025-11-14  https://hydra.nixos.org/build/313394112
✖ (Dependency failed)  nrpl-20150522  2025-10-24  https://hydra.nixos.org/build/310618215
✖ (Dependency failed)  nrpl-20150522  2025-10-05  https://hydra.nixos.org/build/309050589
✖ (Dependency failed)  nrpl-20150522  2025-09-11  https://hydra.nixos.org/build/307165091
✖ (Dependency failed)  nrpl-20150522  2025-08-24  https://hydra.nixos.org/build/305827033

> hydra-check go-away --arch x86_64-darwin --channel nixpkgs-unstable
Build Status for go-away.x86_64-darwin on jobset nixpkgs/unstable
https://hydra.nixos.org/job/nixpkgs/unstable/go-away.x86_64-darwin
✖ (Dependency failed)  go-away-0.7.0  2026-04-01  https://hydra.nixos.org/build/325297197
✖ (Dependency failed)  go-away-0.7.0  2026-03-23  https://hydra.nixos.org/build/325028007
✖ (Dependency failed)  go-away-0.7.0  2026-03-23  https://hydra.nixos.org/build/324474316
✖ (Dependency failed)  go-away-0.7.0  2026-02-24  https://hydra.nixos.org/build/322295530
✖ (Dependency failed)  go-away-0.7.0  2026-02-05  https://hydra.nixos.org/build/320456361
✖ (Dependency failed)  go-away-0.7.0  2026-01-25  https://hydra.nixos.org/build/319909424
✔                      go-away-0.7.0  2026-01-02  https://hydra.nixos.org/build/318300493
✔                      go-away-0.7.0  2025-12-31  https://hydra.nixos.org/build/317998855
✔                      go-away-0.7.0  2025-12-06  https://hydra.nixos.org/build/315958076
✔                      go-away-0.7.0  2025-11-24  https://hydra.nixos.org/build/314336850

> hydra-check go-away --arch x86_64-linux --channel nixpkgs-unstable
Build Status for go-away.x86_64-linux on jobset nixpkgs/unstable
https://hydra.nixos.org/job/nixpkgs/unstable/go-away.x86_64-linux
✖ (Failed)             go-away-0.7.0  2026-04-01  https://hydra.nixos.org/build/325297196
✖ (Dependency failed)  go-away-0.7.0  2026-03-23  https://hydra.nixos.org/build/325028009
✖ (Dependency failed)  go-away-0.7.0  2026-03-23  https://hydra.nixos.org/build/324474390
✔                      go-away-0.7.0  2026-03-17  https://hydra.nixos.org/build/324150000
✔                      go-away-0.7.0  2026-03-01  https://hydra.nixos.org/build/323047267
✔                      go-away-0.7.0  2026-02-27  https://hydra.nixos.org/build/323017235
✔                      go-away-0.7.0  2026-02-26  https://hydra.nixos.org/build/322825758
✔                      go-away-0.7.0  2026-02-24  https://hydra.nixos.org/build/322295485
✔                      go-away-0.7.0  2026-02-10  https://hydra.nixos.org/build/321599521
✔                      go-away-0.7.0  2026-02-07  https://hydra.nixos.org/build/321112682
```
