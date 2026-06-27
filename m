From: "akinomyoga" <akinomyoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blesh: No keyboard input after latest updates
Date: Sat, 27 Jun 2026 08:44:08 +0000
Message-ID: <535733.c4816162669@nixpkgs.nixlore.dev>
In-Reply-To: <535733@nixpkgs.nixlore.dev>
References: <535733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535733#issuecomment-4816162669
X-GitHub-Login: akinomyoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I applied changes to mwg_pp and ble.sh.

- https://github.com/akinomyoga/mwg_pp/commit/715324508c80e9a096efaaad54dcf42209026890
- https://github.com/akinomyoga/ble.sh/commit/88266b9f3e74297fe271881eabd7db97ba55bef5

----

> > In a Linux sandboxed build, `mwg_pp.awk` runs `./make_command.sh hash ...`, but `make_command.sh` has `#!/usr/bin/env bash`. Since `/usr/bin/env` is not available in the Nix Linux sandbox, the command fails with:

In commit [`88266b9`@ble.sh](https://github.com/akinomyoga/ble.sh/commit/88266b9f3e74297fe271881eabd7db97ba55bef5), `./make_command.sh` has been changed to `bash ./make_command.sh`, to be consistent with how `make_command.sh` is called from inside `GNUmakefile`. I'm not sure if `bash` is in `PATH` in the build environment of nixpkgs, but if not, please apply a nixpkgs-specific patch to replace the `bash` part with the absolute path.

> Actually, I've already locally applied `skip-readonly-runtime-dir.patch` with the commit signature extracted from [946ec48](https://github.com/NixOS/nixpkgs/commit/946ec48ea11b539034d491045632cc6f834efec7) (including the author and date), and added further adjustments.

I changed my mind and decided to simply redirect the standard error of `mkdir` in commit [`88266b9`@ble.sh](https://github.com/akinomyoga/ble.sh/commit/88266b9f3e74297fe271881eabd7db97ba55bef5). The reason is explained in `note.txt` in the commit. I assume you understand Japanese.

> 
> As for the changes in `mwg_pp.awk`, the true upstream is actually [in another repository](https://github.com/akinomyoga/mwg_pp/blob/6eb8bfb0352069da5aba6f143b82a58456c36cc2/src/main.awk#L611-L634).
> 
> The call of `print_error()` in the suggested patch for `mwg_pp.awk` causes a failure of the entire processing, but I need to investigate the impact. That is a breaking change and may break the use of `mwg_pp.awk` elsewhere, where a non-zero exit status is allowed. I think the original intent was to mimic the default shell behavior (without `set -e`), in which the exit status does not affect the flow unless `$?` is explicitly referenced. Maybe we should introduce an `mwg_pp` option that is equivalent to `set -e`.

I implemented this as a new environment variable `MWGPP_FLAGS=e` in commit [`7153245`@mwg_pp](https://github.com/akinomyoga/mwg_pp/commit/715324508c80e9a096efaaad54dcf42209026890). After adding other refactorings, the new `mwg_pp.awk` was imported into `ble.sh` in commit [`0569b71`@ble.sh](https://github.com/akinomyoga/ble.sh/commit/0569b71e45d3e1eca4a946bf4895e8c6123486b2), and enabled in `ble.sh` within commit [`88266b9`@ble.sh](https://github.com/akinomyoga/ble.sh/commit/88266b9f3e74297fe271881eabd7db97ba55bef5).
