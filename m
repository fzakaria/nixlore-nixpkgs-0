From: "flip111" <flip111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.compiler.ghc9124: GHC shared libraries built with gold 2.46 fail to link with mold
Date: Fri, 04 Sep 2026 12:35:07 +0000
Message-ID: <557382.c5540501060@nixpkgs.nixlore.dev>
In-Reply-To: <557382@nixpkgs.nixlore.dev>
References: <557382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557382#issuecomment-5540501060
X-GitHub-Login: flip111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebuilt GHC 9.12.4 with each linker as the *writer*, then used each linker as the downstream *reader* when linking a minimal dynamic `Integer`-using module. Rows are the linker used to build GHC’s installed shared libraries; columns are the linker later asked to consume them.

| GHC writer \\ downstream reader | bfd 2.46 | gold 2.46 | mold 2.41.0 | mold 2.42.0 | LLD 21.1.8 |
| --- | --- | --- | --- | --- | --- |
| bfd 2.46 | pass | pass | pass | pass | pass |
| gold 2.46 | pass | pass | pass | **fail** | **fail** |
| mold 2.41.0 | pass | pass | pass | pass | pass |
| mold 2.42.0 | pass | pass | pass | pass | pass |
| LLD 21.1.8 | pass | pass | pass | pass | pass |

The two failures are both for GHC shared libraries written by gold 2.46, whose defined exported dynamic symbols have `.gnu.version` index 0 (`VER_NDX_LOCAL`):

- mold 2.42.0: `invalid version index 0 for defined symbol`
- LLD 21.1.8: `corrupt input file: version definition index 0 ... is out of bounds`

Therefore this is not mold-specific. bfd and gold are permissive readers of gold’s output, while mold 2.42 and LLD reject it. GHC written with bfd, either tested mold version, or LLD was accepted by every tested reader.

One correction to my original reproduction: the pinned nixpkgs revision in the command packages mold 2.41.0, whereas the reported failure requires mold 2.42.0 (which added this validation). The matrix explicitly tests both versions. The LLD failure is independent confirmation that using gold as GHC’s writing linker is the problematic choice.

This supports changing the GHC build default away from gold while retaining explicit support for bfd, mold, and LLD.
