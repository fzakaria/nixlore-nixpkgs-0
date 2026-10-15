From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-full: fix wayland support without a GUI
Date: Thu, 15 Oct 2026 13:40:21 +0000
Message-ID: <571887.r5534040572@nixpkgs.nixlore.dev>
In-Reply-To: <571887@nixpkgs.nixlore.dev>
References: <571887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571887#pullrequestreview-5534040572
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Picked a random open PR to review: I try to review at least one PR for every one I open.)

## Commentary

Changes look good. One non-blocking consideration:

From a skim of the Vim documentation, I note `src/auto/wayland/README.txt` says the Wayland System Integration "requires wayland-scanner to be installed, while https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-dependencies-overview says "software using Wayland usually needs the wayland library at runtime, so wayland should be added to buildInputs. But it also executes the wayland-scanner program as part of the build to generate code, so wayland should also be added to nativeBuildInputs."

In fact, it looks like the `wayland` package doesn't include the `wayland-scanner` executable; that's in the `wayland-scanner` package.  `wayland-scanner` is already in `nativeBuildInputs`, and this PR adds `wayland` to `buildInputs`.  Given the documentation quoted above, I wonder if we actually ought to have one or both packages in both places.

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 2ebb5e07650b0d0cc7bcbe22f4fc4b561572b87f → d74d1bddbecae30894565f2dc5201cddfc654e12

Expand this for a reproducible command.
```sh
npb --base 2ebb5e07650b0d0cc7bcbe22f4fc4b561572b87f --head b0b69943c1bf0285389dbe9c3c3ae1d7fd7b0b82 --patch b0b69943c1bf0285389dbe9c3c3ae1d7fd7b0b82...d74d1bddbecae30894565f2dc5201cddfc654e12 -s aarch64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

✅ → ✅ · 5 packages (4 unique)
- `astroid`
- `tests.vim.test_vim_with_vim_nix_using_plug`
- `tests.vim.test_vim_with_vim_nix`
- `vim-full` = `tests.vim.test-all-plugins-have-vimPlugin-true`

<small>[My Nixpkgs reviewing templates](https://gist.github.com/me-and/a936c8a1b6f515d0fa261383e8344538)</small>
