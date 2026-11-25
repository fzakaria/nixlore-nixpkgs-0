From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libapparmor: fix python bindings detection when cross-compiling
Date: Wed, 25 Nov 2026 13:54:43 +0000
Message-ID: <592986.c7164470276@nixpkgs.nixlore.dev>
In-Reply-To: <592986@nixpkgs.nixlore.dev>
References: <592986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592986#issuecomment-7164470276
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrimmTheShrimp Updated the PR with the proper fix!

Instead of disabling python on cross, I wrapped host's `python3-config` with build `bash` via `PYTHON_CONFIG` when cross-compiling (host `python3-config` is just a POSIX sh script, though its shebang points to host `sh`, so running it through build `bash` makes it work even on non-executable cross targets while `PYTHON` stays on build `python3` for `setup.py`).

In addition, #405780 (`armv7l` failing with `LONG_BIT definition appears wrong`) was caused by the exact same `python3-config` fallback pulling 64-bit build headers, so this lets us drop the `cpu.bits` check from `withPython` as well.

Tested locally and everything builds cleanly now:
- `pkgsCross.aarch64-multiplatform.{libapparmor,python3Packages.libapparmor}`
- `pkgsCross.armv7l-hf-multiplatform.{libapparmor,python3Packages.libapparmor}`
- `pkgsCross.musl64.{libapparmor,python3Packages.libapparmor}` (with sqlite checks skipped pending #592996; verified `import LibAppArmor` at runtime too)
- `pkgsStatic.libapparmor`, `libapparmor`, `python3Packages.libapparmor`
