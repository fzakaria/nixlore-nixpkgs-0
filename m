From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] freqtrade: init at 2026.10, init module
Date: Thu, 26 Nov 2026 21:16:15 +0000
Message-ID: <540082.c7203559867@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082#issuecomment-7203559867
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure of `python31{3,4}Packages.ccxt` was caused by its pinned dependency `aiohttp`: https://github.com/NixOS/nixpkgs/blob/fc9f2078e1ae4c4f1ecb86bfc000516bd7b58bbc/pkgs/development/python-modules/ccxt/deps.nix#L29-L53
```log
[...]
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in tools
tools/gen.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python"
tools/cleanup_changes.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python"
tools/drop_merged_branches.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash"
tools/check_changes.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python3"
tools/check_sum.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python"
substitute(): ERROR: file 'pytest.ini' does not exist
```
I removed it in https://github.com/NixOS/nixpkgs/compare/a88d17fa18a5d128c607708122e457e27c9419e0..07cb9968f95d5191676c989e2e50e53219b56b49 to use the one from nixpkgs as it's accepting `aiohttp>=3.14.3,<3.15` https://github.com/ccxt/ccxt/blob/e6fd82900c9f2b71fa0fa7524d95dd788e2803fc/pyproject.toml#L52 instead of pinning to `aiohttp==3.14.3`.
