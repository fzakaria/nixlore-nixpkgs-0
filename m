From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Tracking:_End=E2=80=90to=E2=80=90end_NixOS_boot_security?=
Date: Fri, 14 Aug 2026 07:05:45 +0000
Message-ID: <549372.c5290531621@nixpkgs.nixlore.dev>
In-Reply-To: <549372@nixpkgs.nixlore.dev>
References: <549372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549372#issuecomment-5290531621
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @baloo!

The underlying autopen protocol does support multiple messages and signing them in parallel, since it’s just exposing methods via [Cap’n Proto RPC](https://capnproto.org/rpc.html). For kernel modules, though, I’m pursuing an approach that doesn’t require us to do signatures on individual modules at all. We can use the [hash‐based Merkle tree integrity checking](https://lore.kernel.org/all/20260505-module-hashes-v5-0-e174a5a49fce@weissschuh.net/) once that lands upstream, but in the meantime I’m pursuing a trick to get a similar end result. I hope to have a PR up for that soon with more details.

In general, I think that it’s best to have as few signature derivations as possible, and keep their reverse dependency closures small, so as to limit how many things require configuring autopen to build and keep as much as possible bit‐identical regardless of what keys are used. (The ISO will inevitably need signed UEFI executables on an ESP, which will inevitably differ based on signing key, but signing kernel modules would mean that the contents of the compressed initramfs would change too, so there’s a tangible difference in how much you require recursive diffoscope‐style diving into in order to satisfy yourself that what Hydra built is functionally equivalent.)

Given the Merkle tree structure of Nix dependency trees, it’s natural to pin as much as possible by content, and only use signatures where we need to tie trust in top‐level entry points to systems like Secure Boot that require embedded signatures with a fixed root certificate. (That’s also why I think doing as much with a Measured Boot approach as possible is the best fit.) So in the end we’ll hopefully have < 10 signature derivations × 2 architectures per Hydra eval; it didn’t feel worthwhile to add support for multiple signatures per invocation at the CLI and Nix levels to me just to get shim down from three signing derivations to one, especially since a one‐to‐one correspondence of signature derivations and signed messages makes the auditing and reproducibility stories simpler in some ways. (Edit: And also of course since shim will need special handling anyway for the Microsoft signatures.)

In terms of supporting wrapper formats, I considered this, but lean towards feeling that encoding format knowledge in the signing service is a mistake – it means having to handle non‐trivial formats in security‐sensitive code and having to trust them on the way back out when reusing upstream signatures, as well as risking ossification of format support and increasing network traffic (e.g. from sending entire kernel images rather than just the Authenticode CMS message). autopen currently deals exclusively in raw signatures, which means any format can be handled in a pure manner in the surrounding Nix derivations;`systemd-sbsign(1)`’s offline signing support is used to handle the Authenticode/PE format, and the X.509 certificate generation works similarly. We can audit the entire chain if we have a transparency log that records derivations and hashes. Since we already have a prepare → sign → attach derivation structure, I think we don’t gain much by baking format support into the protocol. Fedora’s Siguldry service [made the same choice](https://www.jcline.org/blog/fedora/signing/2026/06/20/fedora-artifact-signing-p5.html).
