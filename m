From: "rpb-ant" <rpb-ant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perf: add withPython option
Date: Mon, 04 May 2026 14:54:03 +0000
Message-ID: <516536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516536
X-GitHub-Login: rpb-ant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows building perf without the embedded Python scripting engine, matching the existing withGtk/withZstd/withLibcap toggles. python3 remains in nativeBuildInputs unconditionally since pmu-events/jevents.py needs it at build time. With withPython = false, NO_LIBPYTHON=1 is passed, python3/setuptools drop from buildInputs, and the wrapper PATH omits python3 (binutils-unwrapped stays for `perf annotate`).

Useful for minimal containers that only need record/script/data: closure shrinks from ~280 MB to ~159 MB.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/516536
base-commit: 480491461ffb1b8defb78ca0e0d8f86436906200
