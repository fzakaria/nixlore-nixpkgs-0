From: "TPi-Home" <TPi-Home@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nvidia: split patchelf invocations
Date: Tue, 20 Oct 2026 13:24:15 +0000
Message-ID: <576397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576397
X-GitHub-Login: TPi-Home
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In local testing, applying `--set-rpath` and `--interpreter` together in a single `patchelf` invocation consistently produced an `nvidia-smi` binary that segfaulted. Applying the same changes in separate invocations, with the RPATH set first and the interpreter second, produced a working binary. Applying either change individually also worked.

These results strongly suggest an interaction between the two operations when performed in a single invocation. The underlying cause within `patchelf` has not yet been identified.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576397
base-commit: af9839e576da1d1d549f70e00304274acbaa6d29
