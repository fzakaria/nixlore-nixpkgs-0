From: "0x5t4l1n" <0x5t4l1n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: set PYTHONPATH so subprocesses can find dependencies
Date: Sun, 18 Oct 2026 14:42:19 +0000
Message-ID: <575605.c6251221214@nixpkgs.nixlore.dev>
In-Reply-To: <575605@nixpkgs.nixlore.dev>
References: <575605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575605#issuecomment-6251221214
X-GitHub-Login: 0x5t4l1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Eval failure — root cause and fix

The CI eval was failing on all platforms with:

```
error: attribute 'dependencies' missing
at pkgs/by-name/op/open-webui/package.nix:249:56
  249|     "--set PYTHONPATH ${python3Packages.makePythonPath finalAttrs.dependencies}"
```

**Root cause:** `finalAttrs` in `buildPythonApplication (finalAttrs: { ... })` refers to the processed `mkDerivation` attribute set, not the raw user attrset. Package-level fields like `dependencies` are consumed into `propagatedBuildInputs` internally and not re-exposed — so `finalAttrs.dependencies` does not exist.

**Fix (latest commit):** The dependency list is now hoisted to a `let`-binding (`pyDeps`) in the existing outer `let` block. Both `dependencies = pyDeps` and `makePythonPath pyDeps` in `makeWrapperArgs` reference the same in-scope variable without any `finalAttrs` indirection. The optional-dependencies attribute paths are also fully qualified since they now sit outside the original `with python3Packages;` scope.

The pattern follows the same approach as other packages that need to reference their own dep list from `makeWrapperArgs`.
