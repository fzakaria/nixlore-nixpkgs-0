From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: init at 1.9.0, nixos/bulwark: init, nixos/tests/bulwark: add bulwark test
Date: Tue, 05 May 2026 19:10:55 +0000
Message-ID: <504200.c4382230155@nixpkgs.nixlore.dev>
In-Reply-To: <504200@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200#issuecomment-4382230155
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now, the checks want me to set `__structuredAttrs = true;` but when I do that, building the package locally fails (the checks all succeed).
> 
> ```
> this derivation will be built:
>   /nix/store/rmyqsy6a9j44zn7rzd29830kwwq1a7m6-bulwark-1.4.13.drv
> building '/nix/store/rmyqsy6a9j44zn7rzd29830kwwq1a7m6-bulwark-1.4.13.drv'...
> structuredAttrs is enabled
> Running phase: unpackPhase
> unpacking source archive /nix/store/4ny11lz82gc71mnyrxq4vim2814rbpks-source
> source root is source
> Running phase: patchPhase
> applying patch /nix/store/407ny8r0yqzjbj8whvs173blnffaxlxl-01-localfont.patch
> patching file app/layout.tsx
> Executing npmConfigHook
> Configuring npm
> Validating consistency between /build/source/package-lock.json and /nix/store/mssmg7b1q4946dbww4bwbya6lkc8n6xi-bulwark-1.4.13-npm-deps/package-lock.json
> 
> thread 'main' (25) panicked at src/main.rs:326:58:
> called `Option::unwrap()` on a `None` value
> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
> error: Cannot build '/nix/store/rmyqsy6a9j44zn7rzd29830kwwq1a7m6-bulwark-1.4.13.drv'.
>        Reason: builder failed with exit code 101.
>        Output paths:
>          /nix/store/in47kv6azdlyrhsriq5c74777h12jb58-bulwark-1.4.13
>        Last 14 log lines:
>        > structuredAttrs is enabled
>        > Running phase: unpackPhase
>        > unpacking source archive /nix/store/4ny11lz82gc71mnyrxq4vim2814rbpks-source
>        > source root is source
>        > Running phase: patchPhase
>        > applying patch /nix/store/407ny8r0yqzjbj8whvs173blnffaxlxl-01-localfont.patch
>        > patching file app/layout.tsx
>        > Executing npmConfigHook
>        > Configuring npm
>        > Validating consistency between /build/source/package-lock.json and /nix/store/mssmg7b1q4946dbww4bwbya6lkc8n6xi-bulwark-1.4.13-npm-deps/package-lock.json
>        >
>        > thread 'main' (25) panicked at src/main.rs:326:58:
>        > called `Option::unwrap()` on a `None` value
>        > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
>        For full logs, run:
>          nix log /nix/store/rmyqsy6a9j44zn7rzd29830kwwq1a7m6-bulwark-1.4.13.drv
> ```

It seems to me that for NPM packages `__structureAttrs` does not work yet (#205690 `TODO` section).
I’ll therefore remove it for now.
