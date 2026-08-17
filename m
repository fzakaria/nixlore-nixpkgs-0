From: "mishushakov" <mishushakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.e2b: 1.5.1 -> 2.35.0, python3Packages.e2b-code-interpreter: 1.5.1 -> 2.9.0
Date: Mon, 17 Aug 2026 13:57:57 +0000
Message-ID: <546306.rc3796870777@nixpkgs.nixlore.dev>
In-Reply-To: <546306.rc3693513260@nixpkgs.nixlore.dev>
References: <546306@nixpkgs.nixlore.dev> <546306.rc3693513260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546306#discussion_r3796870777
X-GitHub-Login: mishushakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf-py/default.nix b/pkgs/development/python-modules/protobuf-py/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "0.1.1";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    pname = "protobuf_py";
> +    inherit (finalAttrs) version;
> +    hash = "sha256-a9CKxNjxZhllu+JoVCnXkENwTN0e5yCnqJYXMxdCJAs=";
> +  };

Now on `tag` — thanks for fixing the pipeline. `@e2b/code-interpreter-python@2.9.1` points at the tree that actually says `version = "2.9.1"`, so `rev` is gone:
```nix
src = fetchFromGitHub {
  owner = "e2b-dev";
  repo = "code-interpreter";
  tag = "@e2b/code-interpreter-python@${finalAttrs.version}";
  hash = "sha256-RIKbk0CKqP9KUyi/WDqPGFK3ce/033VwKJR/yJGLPvI=";
};
```
That turned out to be a three-package move rather than a one-line swap: `e2b-code-interpreter` 2.9.1 requires `e2b ^2.39.1`, and `e2b` 2.39.1 requires `pyqwest >=0.9.0,<0.10`. So `pyqwest` 0.7.0 -> 0.9.0, `e2b` 2.36.0 -> 2.39.1, `e2b-code-interpreter` 2.9.0 -> 2.9.1, all in this push. pyqwest 0.9.0 needed no packaging changes — same `[build]` rustflags, same single dependency, same aws-lc-sys 0.41.0.

Four of six now fetch from the repo by tag. Only `protobuf-py` and `protobuf-py-ext` remain on `fetchPypi`, and that is unrelated to E2B's tagging: bufbuild has no tag for 0.1.1 at all, and its only tag `v0.2.0` is rejected by both `connectrpc` (`protobuf-py==0.1.1`) and `e2b` (`<0.2`).

Verified on the new versions: all six build on aarch64-linux and aarch64-darwin, every commit evaluates on its own, and the test counts are `e2b` 256 (up from 228), `connectrpc` 219, `e2b-code-interpreter` 6. Also exercised against the live API on 2.39.1/2.9.1 — sandbox create, streamed command output, file round-trip, `get_info`, `run_code` — with the native protobuf accelerator confirmed active.
