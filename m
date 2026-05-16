From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve.mkDerivation: set `strictDeps` & `__structuredAttrs` to true
Date: Sat, 16 May 2026 19:35:07 +0000
Message-ID: <521001.c4467902903@nixpkgs.nixlore.dev>
In-Reply-To: <521001@nixpkgs.nixlore.dev>
References: <521001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521001#issuecomment-4467902903
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Comparison of affected packages before and after this PR:

### Bit-by-bit identical:
2. `arch-install-scripts`
3. `bash-preexec`
9. `dgoss`
10. `git-ftp`
15. `lixPackageSets.git.nix-direnv`
16. `lixPackageSets.latest.nix-direnv`
17. `lixPackageSets.stable.nix-direnv`
18. `locate-dominating-file` (required a fix to the recipe)
21. `nix-direnv`
22. `packcc`
23. `pdf2odt`
24. `pdfmm`
30. `shunit2`
31. `unix-privesc-check`
34. `yadm`
35. `zxfer`

### Differ in self-referential absolute paths:
One (1). `aaxtomp3` (markdown renumbers the list, [insert some vulgar swearing here])
8. `crypt4gh`
9. `crypt4gh.dist`
14. `kikit`
15. `kikit.dist`
20. `mons`
29. `python314Packages.crypt4gh`
30. `python314Packages.crypt4gh.dist`

### Unreproducable (#521061), but otherwise only differ in self-referential absolute paths:
11. `kicadAddons.kikit`
12. `kicadAddons.kikit-library`

### No longer have the shebangs changed, which is arguably the intended behavior, since the recipes set `solutions.*.interpreter = "none"`:
4. `bashup-events32`: `#!/usr/bin/env bash`
5. `bashup-events44`: `#!/usr/bin/env bash`
6. `bats`: `#!/usr/bin/env bash`, also has some self-referential absolute paths
33. `wsl-vpnkit`: `#!/bin/sh`

### No longer have the shebangs changed, but `interpreter` is not `"none"`:
21. `msmtp`: `#!/usr/bin/env bash`, also has some self-referential absolute paths
26. `pihole`: `#!/usr/bin/env sh`, `#!/usr/bin/env bash`, plus a bunch of absolute paths to self
27. `pihole-web` (references `pihole`)
32. `wgnord`: `#!/bin/sh`

### Unreproducable (#521337), the diff is too noisy:
29. `scap-security-guide`
