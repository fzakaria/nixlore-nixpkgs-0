From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.{matrix,mosaic,toffee}:_0.2.0_?= =?utf-8?q?=E2=86=92_0.3.0?=
Date: Sat, 21 Nov 2026 03:54:43 +0000
Message-ID: <590396.c7056910500@nixpkgs.nixlore.dev>
In-Reply-To: <590396@nixpkgs.nixlore.dev>
References: <590396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590396#issuecomment-7056910500
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Review result

I tested this PR with `nixpkgs-review` on aarch64-darwin at commit `5631e529`.

Result:

* ✅ `ocamlPackages.toffee` builds successfully.
* ❌ `ocamlPackages.matrix` fails.
* ❌ The packages depending on it, `mosaic`, `console`, `console-eio`, `k7` and `nixtamal`, fail as well.

However, the failure is not introduced by the update to 0.3.0: version 0.2.0 on `master` already fails on Hydra with the same problem (build [354003743](https://hydra.nixos.org/build/354003743)).
So this PR does not make the situation on Darwin worse, but it does not fix the existing failure either.

## Cause

The failures occur in `packages/matrix/test/test_runtime_pty.ml`. Two tests are affected:

* `Signals › SIGTSTP stops the job`
* `Signals › continued in the background, it stops again`

Both tests call `ps` to read the process status. Since `ps` is not available in the build environment, the calls fail with the following error:
`Unix.Unix_error(Unix.ENOENT, "create_process", "ps")`

The Darwin builders build without a sandbox, which is why the pty tests are actually run there.

## Approach already tested

I tried adding `ps` from nixpkgs (`ps-adv_cmds-237`) to `nativeCheckInputs`.
However, this does not solve the problem. Instead, the tests still fail, this time with messages such as:
`ps: time: requires entitlement`

The reason appears to be that only the Apple-signed `/bin/ps` is allowed to access the required process information.
Using `/bin/ps` directly, however, would be an impure dependency and therefore not a suitable solution for nixpkgs.

## Suggestion

@toastal: How would you prefer to proceed here?
I see two possible approaches:

1. Skip only the two affected tests on Darwin, provided this can be configured accordingly via windtrap or dune.
2. Skip the pty signal tests on Darwin entirely.

I would be happy to create a follow-up PR implementing either of these solutions if needed.
Such a fix would also resolve the existing ZHF failure on master: #584347.

## AI assistance

Claude Code (Claude Opus 5.5) assisted with the analysis, the review build and testing the `ps` approach. I verified the results myself.
This text was first written in German and then machine-translated. The German original is attached below as a collapsible section.

Original (German)
**Ergebnis des Reviews**
Ich habe den PR mit `nixpkgs-review` auf aarch64-darwin mit Commit `5631e529` getestet.
Ergebnis:

* ✅ `ocamlPackages.toffee` baut erfolgreich.
* ❌ `ocamlPackages.matrix` schlägt fehl.
* ❌ Die davon abhängigen Pakete `mosaic`, `console`, `console-eio`, `k7` und `nixtamal` schlagen ebenfalls fehl.

Der Fehler wird allerdings nicht durch die Aktualisierung auf 0.3.0 eingeführt: Bereits Version 0.2.0 auf `master` schlägt auf Hydra mit demselben Problem fehl (Build 354003743).
Der PR verschlechtert die Situation auf Darwin somit nicht, behebt den bestehenden Fehler aber auch nicht.

**Ursache**
Die Fehler treten in `packages/matrix/test/test_runtime_pty.ml` auf. Betroffen sind zwei Tests:

* `Signals › SIGTSTP stops the job`
* `Signals › continued in the background, it stops again`

Beide Tests rufen `ps` auf, um den Prozessstatus auszulesen. Da `ps` in der Build-Umgebung nicht verfügbar ist, schlagen die Aufrufe mit folgendem Fehler fehl:
`Unix.Unix_error(Unix.ENOENT, "create_process", "ps")`
Die Darwin-Builder bauen ohne Sandbox, weshalb die Pty-Tests dort tatsächlich ausgeführt werden.

**Bereits getesteter Ansatz**
Ich habe versucht, `ps` aus nixpkgs (`ps-adv_cmds-237`) zu den `nativeCheckInputs` hinzuzufügen.
Das löst das Problem allerdings nicht. Stattdessen scheitern die Tests weiterhin, diesmal mit Meldungen wie:
`ps: time: requires entitlement`
Der Grund scheint zu sein, dass nur das von Apple signierte `/bin/ps` auf die benötigten Prozessinformationen zugreifen darf.
`/bin/ps` direkt zu verwenden wäre allerdings eine unreine Abhängigkeit und daher keine geeignete Lösung für nixpkgs.

**Vorschlag**
@toastal: Wie würdest du hier am liebsten vorgehen?
Ich sehe zwei mögliche Ansätze:

1. Nur die beiden betroffenen Tests auf Darwin überspringen, sofern sich das über windtrap oder dune entsprechend konfigurieren lässt.
2. Die Pty-Signal-Tests auf Darwin vollständig überspringen.

Ich kann bei Bedarf gerne einen Folge-PR erstellen, der eine der beiden Lösungen umsetzt.
Ein entsprechender Fix würde nebenbei auch den bestehenden ZHF-Fehler auf master beheben: #584347.

**KI-Unterstützung**
Claude Code (Claude Opus 5.5) hat bei der Analyse, dem Review-Build und dem Test des `ps`-Ansatzes unterstützt. Ich habe die Ergebnisse selbst überprüft.
Der Text wurde zunächst auf Deutsch erstellt und anschließend maschinell übersetzt. Das deutsche Original ist unten als aufklappbarer Anhang beigefügt.

nixpkgs-review report
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590396`
Commit: `5631e52908b1a87d568b3a0d9e0c3274d3dc2e45`

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- nixtamal
- ocamlPackages.console (ocamlPackages_latest.console)
- ocamlPackages.console-eio (ocamlPackages_latest.console-eio)
- ocamlPackages.k7 (ocamlPackages_latest.k7)
- ocamlPackages.matrix (ocamlPackages_latest.matrix)
- ocamlPackages.mosaic (ocamlPackages_latest.mosaic)

  :white_check_mark: 1 package built:

- ocamlPackages.toffee (ocamlPackages_latest.toffee)

---

ocamlPackages.matrix
<pre>
(cd _build/default/packages/matrix/test/cli &amp;&amp; ./test_cli_pty.exe)
matrix.cli.pty: 46 tests
slow tests (12, over 1s):
  3.5s  prompts › a choice
  2.6s  prompts › a masked secret
  2.5s  live › in the background
  2.4s  prompts › a confirmation
  2.0s  live › a tick
  1.8s  outputs › quiet and json
  1.8s  live › a child&#x27;s output
  1.7s  prompts › lines held while asked
  1.4s  live › a live inside a live
  1.3s  live › Ctrl+S, then Ctrl+C
  1.1s  live › lines above, the last frame stays
  1.0s  outputs › how progress shows

46 passed in 34.4s.
Done: 99% (666/668, 2 left, 1 failed) (jobs: 1)
                                               </pre>
