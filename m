From: "mishushakov" <mishushakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.e2b: 1.5.1 -> 2.35.0, python3Packages.e2b-code-interpreter: 1.5.1 -> 2.9.0
Date: Mon, 10 Aug 2026 17:16:58 +0000
Message-ID: <546306.c5243560291@nixpkgs.nixlore.dev>
In-Reply-To: <546306@nixpkgs.nixlore.dev>
References: <546306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546306#issuecomment-5243560291
X-GitHub-Login: mishushakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review — all of it applied and pushed.

- `__structuredAttrs = true` on all six.
- `finalAttrs` on `e2b` and `e2b-code-interpreter` (the other four already used it), including `sourceRoot = "${finalAttrs.src.name}/..."` and `inherit (finalAttrs) version`.
- `changelog` now derives from `finalAttrs.src.tag` on `pyqwest` and `connectrpc`; added one to `e2b` on the same pattern, now that its tags are trustworthy. Checked all three resolve to HTTP 200.
- Added myself to maintainers on all four new packages.
- `fetchFromGitHub` vs `fetchPypi`: answered in the thread above — three moved to the repo, three keep `fetchPypi` with the reason in a comment.

One thing changed beyond the review while I was in there: `protobuf-py`'s accelerator `protobuf-py-ext` is now packaged rather than dropped via `pythonRemoveDeps`. Its environment markers cover every platform nixpkgs builds for, so it is a required dependency, not an optional extra, and `protobuf` silently falls back to a pure Python codec when it is absent — which would have put nixpkgs users on a slower path than upstream's wheels with no signal.

Verification: all six build on aarch64-linux and aarch64-darwin, every commit evaluates on its own, `e2b` runs 228 tests and `connectrpc` 219. x86_64-linux is still unbuilt on my side — I could not get a working nix builder under x86_64 emulation on Darwin, so Hydra will be the first to try it there.
