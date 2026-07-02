From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] cups3: Init Module and Packages
Date: Thu, 02 Jul 2026 19:21:38 +0000
Message-ID: <537916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537916
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the "decoupled" CUPS 3.0 printing stack (cups-local, libcups3, pappl2,
ipp-usb3, cups-sharing) as an alternative to the monolithic cupsd module, along
with a NixOS module and test. Everything is fully operational on my home setup running the module/packages locally, therefore it is ready for PR and further discussions/reviews.

## Motivation

The current services.printing (cupsd) module has known vulnerabilities rooted in
its architecture: one large privileged process handling everything. CUPS 3.0's
decoupled design uses separate, sandboxable daemons instead, and this adds it
as an opt-in alternative for users who want it. This follows a discussion in the Security Matrix channel in which we discussed the need for early opt in testing for such a suite.

## What's included

- libcups3: client library
- pappl2: printer application framework
- cups-local: local print spooler daemon (cupslocald)
- ipp-usb3: USB to IPP bridge
- cups-sharing: currently a skeleton only, not functional upstream yet (see below)
- nixos/modules/services/printing/cups-v3.nix: new module, services.cups-v3
- nixos/tests/cups-v3.nix

## Why some of these point at my fork instead of upstream

libcups3, pappl2, and cups-local currently point at my personal forks
(nick-linux8/<repo>/patches) instead of OpenPrinting upstream. Getting real end to end
printing working surfaced several genuine bugs in the upstream code, not
NixOS packaging issues. Just a few examples:

- a media size dimension swap in cups-local's driver callback
- pappl framing print job bodies with a fixed Content-Length instead of
  chunked transfer encoding, which is the correct approach for a streamed
  body of unknown length and matches how reference IPP clients already
  behave
- a race in cups-local's stdout/stderr pipe draining loop that could report
  a job as completed while it had actually sent 0 bytes to the device

Patches for all of these are in my forks and confirmed against real hardware.
I intend to upstream them to OpenPrinting and re-point these packages at
upstream once merged there. This PR isn't blocked on that happening first.

cups-sharing isn't included as a working component since its upstream
implementation isn't functional yet. I avoided depending on it by fixing
libcups3's cupsConnectDest() to reconnect over the local domain socket
directly for localhost destinations, instead of falling through to a TCP
connect on port 631, which nothing listens on in this decoupled setup. Name
based printing (lp -d, lpstat, etc.) works without cups-sharing as a result.

## AI Usage
I used Claude Sonnet 5 to perform research and identify best practices for the module, since influence was just research I was not sure about a commit trailer since I cross referenced with the documentation myself and wrote/own the code as my own, it's purpose was to speed up the process of digging through documentation for my review... And to summarize this PR(feeling lazy)

People who showed interest:
@LordGrimmauld @doronbehar @K900 @Skyb0rg007 @kuflierl @MagicRB @mweinelt

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/537916
base-commit: 219b7bd1436f7a992546f9ec7092e48e32b16e26
