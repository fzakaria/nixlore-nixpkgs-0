From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gyre-fonts: 2.005 -> 2.501; modernize
Date: Tue, 10 Feb 2026 18:16:41 +0000
Message-ID: <467432.r3780728830@nixpkgs.nixlore.dev>
In-Reply-To: <467432@nixpkgs.nixlore.dev>
References: <467432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467432#pullrequestreview-3780728830
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@afh: not quite sure what's going on here, but I get a hash mismatch when I try to build this?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467432`
Commit: `6f7403939273c8efa2e78df9e1a37fc739bb52d2`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- gyre-fonts
```
┏━ 1 Errors: 
┃ error: hash mismatch in fixed-output derivation '/nix/store/fcp6b3rf0ifn4m8lvsnqqpqy1wmwaylg-source.drv':
┃            likely URL: (unknown)
┃             specified: sha256-fxhsL4SSqFx0eAUlvRkGeWxX9gUSbEUbrMfW3OVvFHc=
┃                   got: sha256-mRPI/rDsx1vDVItG7h29I7VNPYqgSPqChXS6/gVgfNc=
┃         expected path: /nix/store/9fx9b3db2i9r57a7pywxnw8a07gfigvg-source
┃              got path: /nix/store/56jrqnhkpdmgah2r275ihq8p3mb4r9wp-source
┣━ Dependency Graph:
┃       ┌─ ↓ ✔ unzip-6.0
┃    ┌─ ⚠ source failed with hash mismatch after ⏱ 1s
┃ ┌─ ⏸ gyre-fonts-2.501
┃ ⏸ review-shell
┣━━━ Builds          │ Downloads       │ Host                                                
┃        │     │     │     │     │     │ localhost                                           
┃        │     │     │     │ ↓ 1 │     │ https://cache.nixos.org                             
┗━ ∑ ⏵ 0 │ ✔ 0 │ ⏸ 2 │ ↓ 0 │ ↓ 1 │ ⏸ 0 │ ⚠ Exited after 1 build failures at 19:05:46 after 3s
```
Trying what I think the file should resolve to, I ge this hash:
```sh
❯ curlie https://www.gust.org.pl/projects/e-foundry/tex-gyre/whole/tg2_501otf.zip 2>/dev/null | nix hash file /dev/stdin
sha256-1/i+Uxe+xOZEzxbFq/h2q+64PEPb7AzLTu5FFrc7G74=
```
