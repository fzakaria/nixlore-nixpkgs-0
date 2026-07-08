From: "mfocko" <mfocko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tft-cli: init at 0.0.38
Date: Wed, 08 Jul 2026 16:15:51 +0000
Message-ID: <485993.c4916857987@nixpkgs.nixlore.dev>
In-Reply-To: <485993@nixpkgs.nixlore.dev>
References: <485993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485993#issuecomment-4916857987
X-GitHub-Login: mfocko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A few non-blocking suggestions:
> 
> 1. **Add `pythonImportsCheck = [ "tft" ];`** — there are no tests run at build time, so this is a cheap sanity check that the module actually imports. (Upstream module is `tft`, under `src/`.)

Done.

> 2. _(Optional)_ Add a `versionCheckHook` smoke test so `testing-farm --version` is exercised on build:
>    ```nix
>    nativeCheckInputs = [ versionCheckHook ];
>    versionCheckProgramArg = "--version";
>    doInstallCheck = true;
>    ```

Done.

> 3. _(Nit)_ `description = "Testing Farm CLI tool"` — "CLI tool" is slightly redundant; something like `"Command-line interface for Testing Farm"` reads better.

Adjusted.

> 4. _(Nit)_ `__structuredAttrs = true;` isn't needed for a pure-Python package — harmless, but can be dropped.

Passing on this one… I have added it after the CI was failing the last time. From what I understood it is not optional anymore 🤷 

---

Thanks for the review.
