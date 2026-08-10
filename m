From: "mishushakov" <mishushakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.e2b: 1.5.1 -> 2.35.0, python3Packages.e2b-code-interpreter: 1.5.1 -> 2.9.0
Date: Mon, 10 Aug 2026 17:16:41 +0000
Message-ID: <546306.rc3751747059@nixpkgs.nixlore.dev>
In-Reply-To: <546306.rc3693513260@nixpkgs.nixlore.dev>
References: <546306@nixpkgs.nixlore.dev> <546306.rc3693513260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546306#discussion_r3751747059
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

Confirmed, and the tag fix landed — `@e2b/python-sdk@2.36.0` is the first release whose tag points at the version-bump commit rather than the one before it:
```
tag 2.34.0 -> pyproject 2.33.0   x
tag 2.35.0 -> pyproject 2.34.0   x
tag 2.36.0 -> pyproject 2.36.0   ok
```
So `e2b` now uses `fetchFromGitHub` and is bumped to 2.36.0 (2.35.0's tag is still wrong and always will be). That also let me enable the offline half of the test suite — 228 tests covering the new pyqwest/connectrpc transport against an in-process envd frame server.

Result across all six:

| package | source | reason |
| --- | --- | --- |
| `pyqwest` | `fetchFromGitHub` | |
| `connectrpc` | `fetchFromGitHub` | |
| `e2b` | `fetchFromGitHub` | |
| `protobuf-py` | `fetchPypi` | No tag on GitHub for 0.1.1 — the only tag is `v0.2.0`, which neither `connectrpc` (`protobuf-py==0.1.1`) nor `e2b` (`<0.2`) accepts yet |
| `protobuf-py-ext` | `fetchPypi` | Same repo, same missing tag; lockstep with `protobuf-py` |
| `e2b-code-interpreter` | `fetchPypi` | Tags point at the pre-bump commit — `@e2b/code-interpreter-python@2.9.0` still carries `version = "2.8.1"` |

Each `fetchPypi` now carries that reason as a comment. The `code-interpreter` repo hasn't had the tag fix ported yet; once it has, that package can move over too.
