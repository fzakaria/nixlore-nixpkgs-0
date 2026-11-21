From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] c-blosc2: fix heap buffer overflow in zfp compressors
Date: Sat, 21 Nov 2026 05:04:39 +0000
Message-ID: <591157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591157
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Background

The test `gen_plugins_corpus` crashes during a call to `free()` when using the ZFP 8-bit variant from `hdf5plugin`.

Investigating with Guard Malloc (`libgmalloc`) and LLDB revealed heap corruption caused by a write past the end of an output buffer. The error occurs when copying the compressed stream:
```c
memcpy(output, aux_out, zfpsize);
```
## Cause

In `plugins/codecs/zfp/blosc2-zfp.c`, the three compressors `zfp_acc_compress`, `zfp_prec_compress` and `zfp_rate_compress` first use an auxiliary buffer and then copy the result into the actual output buffer.

So far, the only check was whether the compressed size `zfpsize` is greater than or equal to the input size `input_len`.

However, a check against the actual size of the output buffer (`output_len`) was missing.

If the compressed stream is smaller than the input but larger than the available output buffer, the subsequent `memcpy()` writes past the end of the buffer. This corrupts the heap.

The bug is not limited to Darwin. It can also occur on Linux, even though the memory corruption there may not immediately lead to a crash.

## Solution

This PR adds an additional size check to all three ZFP compressors:
```c
|| (int32_t) zfpsize > output_len
```
This ensures that the compressed result fits completely into the intended output buffer.

If the compressed stream is too large, the compressor returns `0`. Blosc then stores the block uncompressed, as in the already existing case of a result that does not compress sufficiently.

The change is made via a new patch:

`pkgs/by-name/c-/c-blosc2/zfp-check-output-size.patch`

The patch is included via `patches` in `package.nix`.

## Tests

Tested on aarch64-darwin with the following result:

| Package / variant | Result |
|---|---|
| `c-blosc2` (default, 64 bit) | All 1651 tests passed |
| `c-blosc2` (ZFP 8 bit via `hdf5plugin`) | All 1650 tests passed, including `gen_plugins_corpus` |
| `hdf5plugin` (Python 3.13) | Built successfully |
| `hdf5plugin` (Python 3.14) | Built successfully |
| `silx` | Built successfully |
| python `blosc2` | Built successfully |
| `tables` | Built successfully |

In particular, the previously problematic test `gen_plugins_corpus` stays enabled and now also passes with the ZFP 8-bit variant.

## Impact

* No test is disabled or skipped.
* The fix applies to all ZFP compression variants and platforms.
* The patch fixes the cause of the heap corruption instead of merely working around the failing test.
* Dependent packages were rebuilt successfully.

The exact number of required rebuilds will be determined by the nixpkgs CI label after the push.

## Further notes

* Upstream `main` currently contains the same faulty code.
* A corresponding upstream issue or upstream PR will be submitted separately to Blosc/c-blosc2.
* Related to ZHF: #584347

AI disclosure: AI assistance (Claude Code, Claude Opus 5.5) was used in investigating and creating this fix. The bug analysis, the changes and the test results were reviewed.

This description was written by me in German and machine-translated; the original is included below.

Original (German)
**Hintergrund**

Der Test `gen_plugins_corpus` stürzt bei Verwendung der ZFP-8-Bit-Variante aus `hdf5plugin` während eines Aufrufs von `free()` ab.

Die Untersuchung mit Guard Malloc (`libgmalloc`) und LLDB hat eine Beschädigung des Heaps durch einen Schreibzugriff über das Ende eines Ausgabepuffers hinaus aufgedeckt. Der Fehler tritt beim Kopieren des komprimierten Datenstroms auf:
```c
memcpy(output, aux_out, zfpsize);
```
**Ursache**

In `plugins/codecs/zfp/blosc2-zfp.c` verwenden die drei Kompressoren `zfp_acc_compress`, `zfp_prec_compress` und `zfp_rate_compress` zunächst einen Hilfspuffer und kopieren das Ergebnis anschließend in den eigentlichen Ausgabepuffer.

Bisher wurde lediglich geprüft, ob die komprimierte Größe `zfpsize` mindestens so groß wie die Eingabegröße `input_len` ist.

Es fehlte jedoch eine Prüfung gegen die tatsächliche Größe des Ausgabepuffers (`output_len`).

Wenn der komprimierte Datenstrom zwar kleiner als die Eingabe, aber größer als der verfügbare Ausgabepuffer ist, wird beim anschließenden `memcpy()` über das Pufferende hinausgeschrieben. Dadurch wird der Heap beschädigt.

Der Fehler ist nicht auf Darwin beschränkt. Unter Linux kann er ebenfalls auftreten, auch wenn die Speicherbeschädigung dort möglicherweise nicht unmittelbar zu einem Absturz führt.

**Lösung**

Dieser PR ergänzt in allen drei ZFP-Kompressoren eine zusätzliche Größenprüfung:
```c
|| (int32_t) zfpsize > output_len
```
Damit wird sichergestellt, dass das komprimierte Ergebnis vollständig in den vorgesehenen Ausgabepuffer passt.

Ist der komprimierte Datenstrom zu groß, gibt der Kompressor `0` zurück. Blosc verwendet daraufhin wie im bereits vorhandenen Fall eines nicht ausreichend komprimierenden Ergebnisses den Block unkomprimiert.

Die Änderung erfolgt über einen neuen Patch:

`pkgs/by-name/c-/c-blosc2/zfp-check-output-size.patch`

Der Patch wird über `patches` in `package.nix` eingebunden.

**Tests**

Getestet auf aarch64-darwin mit folgendem Ergebnis:

| Paket / Variante | Ergebnis |
|---|---|
| `c-blosc2` (Standard, 64 Bit) | Alle 1651 Tests bestanden |
| `c-blosc2` (ZFP 8 Bit über `hdf5plugin`) | Alle 1650 Tests bestanden, einschließlich `gen_plugins_corpus` |
| `hdf5plugin` (Python 3.13) | Erfolgreich gebaut |
| `hdf5plugin` (Python 3.14) | Erfolgreich gebaut |
| `silx` | Erfolgreich gebaut |
| python `blosc2` | Erfolgreich gebaut |
| `tables` | Erfolgreich gebaut |

Insbesondere bleibt der zuvor problematische Test `gen_plugins_corpus` aktiviert und besteht nun auch mit der ZFP-8-Bit-Variante.

**Auswirkungen**

* Kein Test wird deaktiviert oder übersprungen.
* Der Fix gilt für alle ZFP-Kompressionsvarianten und Plattformen.
* Der Patch behebt die Ursache der Heap-Beschädigung statt lediglich den fehlschlagenden Test zu umgehen.
* Abhängige Pakete wurden erfolgreich neu gebaut.

Die genaue Anzahl der erforderlichen Neubauten wird durch das nixpkgs-CI-Label nach dem Push ermittelt.

**Weitere Hinweise**

* Upstream enthält `main` derzeit denselben fehlerhaften Code.
* Ein entsprechendes Upstream-Issue bzw. ein Upstream-PR wird separat bei Blosc/c-blosc2 eingereicht.
* Bezug zu ZHF: #584347

KI-Offenlegung: Bei der Untersuchung und Erstellung dieses Fixes wurde KI-Unterstützung (Claude Code, Claude Opus 5.5) verwendet. Die Fehleranalyse, die Änderungen und die Testergebnisse wurden überprüft.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591157
base-commit: c3b998651c54ff8237b32d2e82055d372d76f140
