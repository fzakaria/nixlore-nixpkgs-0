From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: add license to be in complaince
Date: Thu, 08 Jan 2026 15:40:32 +0000
Message-ID: <477742.c3724444537@nixpkgs.nixlore.dev>
In-Reply-To: <477742@nixpkgs.nixlore.dev>
References: <477742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477742#issuecomment-3724444537
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The arguments here are mostly recapitulating what was already discussed on Matrix without engaging with the substance of the points raised. There is a possible productive discussion to be had about the copyright of the macOS SDK and the limitations Hydra has around pushing builds to the cache, but I don’t think it’s going to happen on this PR.

To repeat my general position for the record, though: if the package output was encumbered by the Xcode EULA, then it wouldn’t even be `lib.licenses.unfreeRedistributable`, but even setting aside the fact that the software update package we source the SDK from isn’t gated behind that EULA, I believe that what we need from the SDK is most likely uncopyrightable or at least clearly fair use. The SDK primarily contains interface definitions and linker stubs rather than any executable code – the actual library code ships with the OS – but we strip it to remove all encumbered executable binary code like compiler tools. What we use from the SDK is almost entirely machine‐generated lists of symbol names for linking (`.tbd` files), interface definitions (hand‐written C/Objective‐C `.h` and `.modulemap` files, and Swift mapping glue in the form of `.apinotes` and `.swiftoverlay` files and machine‐generated `.swiftinterface` files), and general SDK metadata (`.plist` files).

The potential creativity here is limited to API structure and symbol names, which are of course required for interoperability and embedded in every binary for the platform. I believe that all of these are likely uncopyrightable in the EU and, although the status of the copyrightability of APIs is ambiguous in the US, I think they would easily clear the *Google v. Oracle* bar for fair use; in any case, we go by EU rules for the cache in practice, given the Foundation’s jurisdiction and the fact that we ship software encumbered by software patents. See [Directive 2009/24/EC](https://eur-lex.europa.eu/legal-content/EN/TXT/PDF/?uri=CELEX:32009L0024) and [some commentary](https://kempitlaw.com/insights/apis-software-copyright-in-2021-a-view-from-each-side-of-the-pond/) for background on the EU law regarding software copyrights.

The main hesitation I would have around potential copyright is around documentation comments in `.h` and `.swiftdoc` files, and non‐trivial macro logic in `.h` files; we could potentially look into stripping these out, or regenerating header files from scratch with `libclang`, if necessary. (C++ headers that often contain non‐trivial implementation definitions would also pose a potential concern, but the macOS platform APIs make almost no use of it.)

Of course, it’s always possible we do not strip out everything we should, and we should fix any such cases, but that is true of various packages in the tree we strip out encumbered portions from.

The current state of the PR doesn’t make sense given the placeholder text; I was asked to provide an official written statement to link to in the comment, but it’s not a priority for me and I don’t really have time for that, so this PR is unlikely to progress; I’m making the call to close this, as it’s a time sink for Darwin maintainers. To be very explicit, this is in my capacity as a Darwin team member (and, I suppose, a `lib/licenses.nix` code owner), but *not* as a Nixpkgs core team member and certainly not as any kind of lawyer.
