From: "thrix" <thrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tft-cli: init at 0.0.38
Date: Wed, 08 Jul 2026 14:49:59 +0000
Message-ID: <485993.c4916060112@nixpkgs.nixlore.dev>
In-Reply-To: <485993@nixpkgs.nixlore.dev>
References: <485993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485993#issuecomment-4916060112
X-GitHub-Login: thrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Result of `nixpkgs-review pr 485993` run on x86_64-linux:**

```
1 package built:
tft-cli
```

Builds fine. Runtime deps match upstream `pyproject.toml` exactly, license (`Apache-2.0` → `asl20`) and `mainProgram` are correct. A few non-blocking suggestions:

1. **Add `pythonImportsCheck = [ "tft" ];`** — there are no tests run at build time, so this is a cheap sanity check that the module actually imports. (Upstream module is `tft`, under `src/`.)
2. *(Optional)* Add a `versionCheckHook` smoke test so `testing-farm --version` is exercised on build:
   ```nix
   nativeCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
   ```
3. *(Nit)* `description = "Testing Farm CLI tool"` — "CLI tool" is slightly redundant; something like `"Command-line interface for Testing Farm"` reads better.
4. *(Nit)* `__structuredAttrs = true;` isn't needed for a pure-Python package — harmless, but can be dropped.

Generated-by: Claude Code
