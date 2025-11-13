From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] syntax: unbreak on Linux
Date: Thu, 13 Nov 2025 12:53:14 +0000
Message-ID: <461232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461232
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF: #457852
```console
> hydra-check syntax
Build Status for nixpkgs.syntax.x86_64-linux on jobset nixos/trunk-combined
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.syntax.x86_64-linux
✖ (Failed)  syntax-0.1.27  2025-11-11  https://hydra.nixos.org/build/310488610
✖ (Failed)  syntax-0.1.27  2025-10-10  https://hydra.nixos.org/build/308929070
✖ (Failed)  syntax-0.1.27  2025-09-10  https://hydra.nixos.org/build/307008213
✖ (Failed)  syntax-0.1.27  2025-08-25  https://hydra.nixos.org/build/305689289
✖ (Failed)  syntax-0.1.27  2025-07-27  https://hydra.nixos.org/build/303464515
✖ (Failed)  syntax-0.1.27  2025-07-14  https://hydra.nixos.org/build/302491721
✖ (Failed)  syntax-0.1.27  2025-06-20  https://hydra.nixos.org/build/300686553
✖ (Failed)  syntax-0.1.27  2025-05-16  https://hydra.nixos.org/build/297247656
✖ (Failed)  syntax-0.1.27  2025-05-05  https://hydra.nixos.org/build/296252224
✖ (Failed)  syntax-0.1.27  2025-04-24  https://hydra.nixos.org/build/295079910
```
After this change
```bash
bnf_path="$(mktemp -u)"
curl -o "$bnf_path" 'https://raw.githubusercontent.com/DmitrySoshnikov/syntax/refs/tags/v0.1.27/examples/bnf.bnf'
nix run .#syntax -- --mode SLR1 --grammar "$bnf_path" --table --collection --sets all
```
It prints
```plaintext

First set:

┌────────────────┬──────────────────────┐
│ Symbol         │ First set            │
├────────────────┼──────────────────────┤
│ $accept        │ MODULE_INCLUDE, '%%' │
├────────────────┼──────────────────────┤
│ Spec           │ MODULE_INCLUDE, '%%' │
├────────────────┼──────────────────────┤
│ OptModInc      │ MODULE_INCLUDE, ε    │
├────────────────┼──────────────────────┤
│ ProductionList │ ID                   │
├────────────────┼──────────────────────┤
│ Production     │ ID                   │
├────────────────┼──────────────────────┤
│ LHS            │ ID                   │
├────────────────┼──────────────────────┤
│ HandleList     │ ID, STRING, CODE, ε  │
├────────────────┼──────────────────────┤
│ HandleAction   │ ID, STRING, CODE, ε  │
├────────────────┼──────────────────────┤
│ Handle         │ ID, STRING, ε        │
├────────────────┼──────────────────────┤
│ Entries        │ ID, STRING           │
├────────────────┼──────────────────────┤
│ Entry          │ ID, STRING           │
├────────────────┼──────────────────────┤
│ Action         │ CODE, ε              │
└────────────────┴──────────────────────┘


Follow set:

┌────────────────┬────────────────────────────┐
│ Symbol         │ Follow set                 │
├────────────────┼────────────────────────────┤
│ $accept        │                            │
├────────────────┼────────────────────────────┤
│ Spec           │ $                          │
├────────────────┼────────────────────────────┤
│ OptModInc      │ '%%'                       │
├────────────────┼────────────────────────────┤
│ ProductionList │ $, ID                      │
├────────────────┼────────────────────────────┤
│ Production     │ $, ID                      │
├────────────────┼────────────────────────────┤
│ LHS            │ ':'                        │
├────────────────┼────────────────────────────┤
│ HandleList     │ ';', '|'                   │
├────────────────┼────────────────────────────┤
│ HandleAction   │ ';', '|'                   │
├────────────────┼────────────────────────────┤
│ Handle         │ CODE, ';', '|'             │
├────────────────┼────────────────────────────┤
│ Entries        │ CODE, ';', '|', ID, STRING │
├────────────────┼────────────────────────────┤
│ Entry          │ CODE, ';', '|', ID, STRING │
├────────────────┼────────────────────────────┤
│ Action         │ ';', '|'                   │
└────────────────┴────────────────────────────┘


Predict set:

┌────────────────────────────────────────────────┬───────────────────────────────┐
│ Production                                     │ Predict set                   │
├────────────────────────────────────────────────┼───────────────────────────────┤
│ 0. $accept -> Spec                             │ MODULE_INCLUDE, '%%'          │
├────────────────────────────────────────────────┼───────────────────────────────┤
│ 1. Spec -> OptModInc '%%' ProductionList       │ MODULE_INCLUDE, '%%'          │
├────────────────────────────────────────────────┼───────────────────────────────┤
│ 2. OptModInc -> MODULE_INCLUDE                 │ MODULE_INCLUDE                │
├────────────────────────────────────────────────┼───────────────────────────────┤
│ 4. ProductionList -> ProductionList Production │ ID                            │
├────────────────────────────────────────────────┼───────────────────────────────┤
│ 5.                 | Production                │ ID                            │
├────────────────────────────────────────────────┼───────────────────────────────┤
│ 6. Production -> LHS ':' HandleList ';'        │ ID                            │
├────────────────────────────────────────────────┼───────────────────────────────┤
│ 7. LHS -> ID                                   │ ID                            │
├────────────────────────────────────────────────┼───────────────────────────────┤
│ 8. HandleList -> HandleList '|' HandleAction   │ ID, STRING, CODE, '|'         │
├────────────────────────────────────────────────┼───────────────────────────────┤
│ 9.             | HandleAction                  │ ID, STRING, CODE, ε, ';', '|' │
├────────────────────────────────────────────────┼───────────────────────────────┤
│ 10. HandleAction -> Handle Action              │ ID, STRING, CODE, ε, ';', '|' │
├────────────────────────────────────────────────┼───────────────────────────────┤
│ 11. Handle -> Entries                          │ ID, STRING                    │
├────────────────────────────────────────────────┼───────────────────────────────┤
│ 13. Entries -> Entries Entry                   │ ID, STRING                    │
├────────────────────────────────────────────────┼───────────────────────────────┤
│ 14.          | Entry                           │ ID, STRING                    │
├────────────────────────────────────────────────┼───────────────────────────────┤
│ 15. Entry -> ID                                │ ID                            │
├────────────────────────────────────────────────┼───────────────────────────────┤
│ 16.        | STRING                            │ STRING                        │
├────────────────────────────────────────────────┼───────────────────────────────┤
│ 17. Action -> CODE                             │ CODE                          │
└────────────────────────────────────────────────┴───────────────────────────────┘


Parsing mode: SLR(1).

Canonical collection of LR items:

Grammar:

     0. $accept -> Spec
    --------------------
     1. Spec -> OptModInc '%%' ProductionList
     2. OptModInc -> MODULE_INCLUDE
     3.            | ε
     4. ProductionList -> ProductionList Production
     5.                 | Production
     6. Production -> LHS ':' HandleList ';'
     7. LHS -> ID
     8. HandleList -> HandleList '|' HandleAction
     9.             | HandleAction
    10. HandleAction -> Handle Action
    11. Handle -> Entries
    12.         | ε
    13. Entries -> Entries Entry
    14.          | Entry
    15. Entry -> ID
    16.        | STRING
    17. Action -> CODE
    18.         | ε

State 0:
  - $accept -> • Spec (kernel, goes to state 1)
  - Spec -> • OptModInc '%%' ProductionList (goes to state 2)
  - OptModInc -> • MODULE_INCLUDE (shift, goes to state 3)
  - OptModInc -> • ε (reduce by production 3)

State 1: (final, accept)
  - $accept -> Spec • (kernel, accept)

State 2:
  - Spec -> OptModInc • '%%' ProductionList (kernel, shift, goes to state 4)

State 3: (final)
  - OptModInc -> MODULE_INCLUDE • (kernel, reduce by production 2)

State 4:
  - Spec -> OptModInc '%%' • ProductionList (kernel, goes to state 5)
  - ProductionList -> • ProductionList Production (goes to state 5)
  - ProductionList -> • Production (goes to state 6)
  - Production -> • LHS ':' HandleList ';' (goes to state 7)
  - LHS -> • ID (shift, goes to state 8)

State 5:
  - Spec -> OptModInc '%%' ProductionList • (kernel, reduce by production 1)
  - ProductionList -> ProductionList • Production (kernel, goes to state 9)
  - Production -> • LHS ':' HandleList ';' (goes to state 7)
  - LHS -> • ID (shift, goes to state 8)

State 6: (final)
  - ProductionList -> Production • (kernel, reduce by production 5)

State 7:
  - Production -> LHS • ':' HandleList ';' (kernel, shift, goes to state 10)

State 8: (final)
  - LHS -> ID • (kernel, reduce by production 7)

State 9: (final)
  - ProductionList -> ProductionList Production • (kernel, reduce by production 4)

State 10:
  - Production -> LHS ':' • HandleList ';' (kernel, goes to state 11)
  - HandleList -> • HandleList '|' HandleAction (goes to state 11)
  - HandleList -> • HandleAction (goes to state 12)
  - HandleAction -> • Handle Action (goes to state 13)
  - Handle -> • Entries (goes to state 14)
  - Handle -> • ε (reduce by production 12)
  - Entries -> • Entries Entry (goes to state 14)
  - Entries -> • Entry (goes to state 15)
  - Entry -> • ID (shift, goes to state 16)
  - Entry -> • STRING (shift, goes to state 17)

State 11:
  - Production -> LHS ':' HandleList • ';' (kernel, shift, goes to state 18)
  - HandleList -> HandleList • '|' HandleAction (kernel, shift, goes to state 19)

State 12: (final)
  - HandleList -> HandleAction • (kernel, reduce by production 9)

State 13:
  - HandleAction -> Handle • Action (kernel, goes to state 21)
  - Action -> • CODE (shift, goes to state 22)
  - Action -> • ε (reduce by production 18)

State 14:
  - Handle -> Entries • (kernel, reduce by production 11)
  - Entries -> Entries • Entry (kernel, goes to state 23)
  - Entry -> • ID (shift, goes to state 16)
  - Entry -> • STRING (shift, goes to state 17)

State 15: (final)
  - Entries -> Entry • (kernel, reduce by production 14)

State 16: (final)
  - Entry -> ID • (kernel, reduce by production 15)

State 17: (final)
  - Entry -> STRING • (kernel, reduce by production 16)

State 18: (final)
  - Production -> LHS ':' HandleList ';' • (kernel, reduce by production 6)

State 19:
  - HandleList -> HandleList '|' • HandleAction (kernel, goes to state 20)
  - HandleAction -> • Handle Action (goes to state 13)
  - Handle -> • Entries (goes to state 14)
  - Handle -> • ε (reduce by production 12)
  - Entries -> • Entries Entry (goes to state 14)
  - Entries -> • Entry (goes to state 15)
  - Entry -> • ID (shift, goes to state 16)
  - Entry -> • STRING (shift, goes to state 17)

State 20: (final)
  - HandleList -> HandleList '|' HandleAction • (kernel, reduce by production 8)

State 21: (final)
  - HandleAction -> Handle Action • (kernel, reduce by production 10)

State 22: (final)
  - Action -> CODE • (kernel, reduce by production 17)

State 23: (final)
  - Entries -> Entries Entry • (kernel, reduce by production 13)

Grammar:

     0. $accept -> Spec
    --------------------
     1. Spec -> OptModInc '%%' ProductionList
     2. OptModInc -> MODULE_INCLUDE
     3.            | ε
     4. ProductionList -> ProductionList Production
     5.                 | Production
     6. Production -> LHS ':' HandleList ';'
     7. LHS -> ID
     8. HandleList -> HandleList '|' HandleAction
     9.             | HandleAction
    10. HandleAction -> Handle Action
    11. Handle -> Entries
    12.         | ε
    13. Entries -> Entries Entry
    14.          | Entry
    15. Entry -> ID
    16.        | STRING
    17. Action -> CODE
    18.         | ε

SLR(1) parsing table:

┌────┬──────┬─────┬─────┬─────┬────────────────┬─────┬────────┬──────┬─────┬──────┬───────────┬────────────────┬────────────┬─────┬────────────┬──────────────┬────────┬─────────┬───────┬────────┐
│    │ '%%' │ ':' │ ';' │ '|' │ MODULE_INCLUDE │ ID  │ STRING │ CODE │ $   │ Spec │ OptModInc │ ProductionList │ Production │ LHS │ HandleList │ HandleAction │ Handle │ Entries │ Entry │ Action │
├────┼──────┼─────┼─────┼─────┼────────────────┼─────┼────────┼──────┼─────┼──────┼───────────┼────────────────┼────────────┼─────┼────────────┼──────────────┼────────┼─────────┼───────┼────────┤
│ 0  │ r3   │     │     │     │ s3             │     │        │      │     │ 1    │ 2         │                │            │     │            │              │        │         │       │        │
├────┼──────┼─────┼─────┼─────┼────────────────┼─────┼────────┼──────┼─────┼──────┼───────────┼────────────────┼────────────┼─────┼────────────┼──────────────┼────────┼─────────┼───────┼────────┤
│ 1  │      │     │     │     │                │     │        │      │ acc │      │           │                │            │     │            │              │        │         │       │        │
├────┼──────┼─────┼─────┼─────┼────────────────┼─────┼────────┼──────┼─────┼──────┼───────────┼────────────────┼────────────┼─────┼────────────┼──────────────┼────────┼─────────┼───────┼────────┤
│ 2  │ s4   │     │     │     │                │     │        │      │     │      │           │                │            │     │            │              │        │         │       │        │
├────┼──────┼─────┼─────┼─────┼────────────────┼─────┼────────┼──────┼─────┼──────┼───────────┼────────────────┼────────────┼─────┼────────────┼──────────────┼────────┼─────────┼───────┼────────┤
│ 3  │ r2   │     │     │     │                │     │        │      │     │      │           │                │            │     │            │              │        │         │       │        │
├────┼──────┼─────┼─────┼─────┼────────────────┼─────┼────────┼──────┼─────┼──────┼───────────┼────────────────┼────────────┼─────┼────────────┼──────────────┼────────┼─────────┼───────┼────────┤
│ 4  │      │     │     │     │                │ s8  │        │      │     │      │           │ 5              │ 6          │ 7   │            │              │        │         │       │        │
├────┼──────┼─────┼─────┼─────┼────────────────┼─────┼────────┼──────┼─────┼──────┼───────────┼────────────────┼────────────┼─────┼────────────┼──────────────┼────────┼─────────┼───────┼────────┤
│ 5  │      │     │     │     │                │ s8  │        │      │ r1  │      │           │                │ 9          │ 7   │            │              │        │         │       │        │
├────┼──────┼─────┼─────┼─────┼────────────────┼─────┼────────┼──────┼─────┼──────┼───────────┼────────────────┼────────────┼─────┼────────────┼──────────────┼────────┼─────────┼───────┼────────┤
│ 6  │      │     │     │     │                │ r5  │        │      │ r5  │      │           │                │            │     │            │              │        │         │       │        │
├────┼──────┼─────┼─────┼─────┼────────────────┼─────┼────────┼──────┼─────┼──────┼───────────┼────────────────┼────────────┼─────┼────────────┼──────────────┼────────┼─────────┼───────┼────────┤
│ 7  │      │ s10 │     │     │                │     │        │      │     │      │           │                │            │     │            │              │        │         │       │        │
├────┼──────┼─────┼─────┼─────┼────────────────┼─────┼────────┼──────┼─────┼──────┼───────────┼────────────────┼────────────┼─────┼────────────┼──────────────┼────────┼─────────┼───────┼────────┤
│ 8  │      │ r7  │     │     │                │     │        │      │     │      │           │                │            │     │            │              │        │         │       │        │
├────┼──────┼─────┼─────┼─────┼────────────────┼─────┼────────┼──────┼─────┼──────┼───────────┼────────────────┼────────────┼─────┼────────────┼──────────────┼────────┼─────────┼───────┼────────┤
│ 9  │      │     │     │     │                │ r4  │        │      │ r4  │      │           │                │            │     │            │              │        │         │       │        │
├────┼──────┼─────┼─────┼─────┼────────────────┼─────┼────────┼──────┼─────┼──────┼───────────┼────────────────┼────────────┼─────┼────────────┼──────────────┼────────┼─────────┼───────┼────────┤
│ 10 │      │     │ r12 │ r12 │                │ s16 │ s17    │ r12  │     │      │           │                │            │     │ 11         │ 12           │ 13     │ 14      │ 15    │        │
├────┼──────┼─────┼─────┼─────┼────────────────┼─────┼────────┼──────┼─────┼──────┼───────────┼────────────────┼────────────┼─────┼────────────┼──────────────┼────────┼─────────┼───────┼────────┤
│ 11 │      │     │ s18 │ s19 │                │     │        │      │     │      │           │                │            │     │            │              │        │         │       │        │
├────┼──────┼─────┼─────┼─────┼────────────────┼─────┼────────┼──────┼─────┼──────┼───────────┼────────────────┼────────────┼─────┼────────────┼──────────────┼────────┼─────────┼───────┼────────┤
│ 12 │      │     │ r9  │ r9  │                │     │        │      │     │      │           │                │            │     │            │              │        │         │       │        │
├────┼──────┼─────┼─────┼─────┼────────────────┼─────┼────────┼──────┼─────┼──────┼───────────┼────────────────┼────────────┼─────┼────────────┼──────────────┼────────┼─────────┼───────┼────────┤
│ 13 │      │     │ r18 │ r18 │                │     │        │ s22  │     │      │           │                │            │     │            │              │        │         │       │ 21     │
├────┼──────┼─────┼─────┼─────┼────────────────┼─────┼────────┼──────┼─────┼──────┼───────────┼────────────────┼────────────┼─────┼────────────┼──────────────┼────────┼─────────┼───────┼────────┤
│ 14 │      │     │ r11 │ r11 │                │ s16 │ s17    │ r11  │     │      │           │                │            │     │            │              │        │         │ 23    │        │
├────┼──────┼─────┼─────┼─────┼────────────────┼─────┼────────┼──────┼─────┼──────┼───────────┼────────────────┼────────────┼─────┼────────────┼──────────────┼────────┼─────────┼───────┼────────┤
│ 15 │      │     │ r14 │ r14 │                │ r14 │ r14    │ r14  │     │      │           │                │            │     │            │              │        │         │       │        │
├────┼──────┼─────┼─────┼─────┼────────────────┼─────┼────────┼──────┼─────┼──────┼───────────┼────────────────┼────────────┼─────┼────────────┼──────────────┼────────┼─────────┼───────┼────────┤
│ 16 │      │     │ r15 │ r15 │                │ r15 │ r15    │ r15  │     │      │           │                │            │     │            │              │        │         │       │        │
├────┼──────┼─────┼─────┼─────┼────────────────┼─────┼────────┼──────┼─────┼──────┼───────────┼────────────────┼────────────┼─────┼────────────┼──────────────┼────────┼─────────┼───────┼────────┤
│ 17 │      │     │ r16 │ r16 │                │ r16 │ r16    │ r16  │     │      │           │                │            │     │            │              │        │         │       │        │
├────┼──────┼─────┼─────┼─────┼────────────────┼─────┼────────┼──────┼─────┼──────┼───────────┼────────────────┼────────────┼─────┼────────────┼──────────────┼────────┼─────────┼───────┼────────┤
│ 18 │      │     │     │     │                │ r6  │        │      │ r6  │      │           │                │            │     │            │              │        │         │       │        │
├────┼──────┼─────┼─────┼─────┼────────────────┼─────┼────────┼──────┼─────┼──────┼───────────┼────────────────┼────────────┼─────┼────────────┼──────────────┼────────┼─────────┼───────┼────────┤
│ 19 │      │     │ r12 │ r12 │                │ s16 │ s17    │ r12  │     │      │           │                │            │     │            │ 20           │ 13     │ 14      │ 15    │        │
├────┼──────┼─────┼─────┼─────┼────────────────┼─────┼────────┼──────┼─────┼──────┼───────────┼────────────────┼────────────┼─────┼────────────┼──────────────┼────────┼─────────┼───────┼────────┤
│ 20 │      │     │ r8  │ r8  │                │     │        │      │     │      │           │                │            │     │            │              │        │         │       │        │
├────┼──────┼─────┼─────┼─────┼────────────────┼─────┼────────┼──────┼─────┼──────┼───────────┼────────────────┼────────────┼─────┼────────────┼──────────────┼────────┼─────────┼───────┼────────┤
│ 21 │      │     │ r10 │ r10 │                │     │        │      │     │      │           │                │            │     │            │              │        │         │       │        │
├────┼──────┼─────┼─────┼─────┼────────────────┼─────┼────────┼──────┼─────┼──────┼───────────┼────────────────┼────────────┼─────┼────────────┼──────────────┼────────┼─────────┼───────┼────────┤
│ 22 │      │     │ r17 │ r17 │                │     │        │      │     │      │           │                │            │     │            │              │        │         │       │        │
├────┼──────┼─────┼─────┼─────┼────────────────┼─────┼────────┼──────┼─────┼──────┼───────────┼────────────────┼────────────┼─────┼────────────┼──────────────┼────────┼─────────┼───────┼────────┤
│ 23 │      │     │ r13 │ r13 │                │ r13 │ r13    │ r13  │     │      │           │                │            │     │            │              │        │         │       │        │
└────┴──────┴─────┴─────┴─────┴────────────────┴─────┴────────┴──────┴─────┴──────┴───────────┴────────────────┴────────────┴─────┴────────────┴──────────────┴────────┴─────────┴───────┴────────┘

```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

cc: @h7x4

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/461232
base-commit: 2feff92fed1582bfce56ddcaa61fefa003ddd310
