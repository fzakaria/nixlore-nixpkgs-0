From: "AprilGrimoire" <AprilGrimoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Show download progress during `fetchNpmDeps` builds
Date: Wed, 18 Nov 2026 05:06:02 +0000
Message-ID: <589755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/589755
X-GitHub-Login: AprilGrimoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On x86-64 Linux with Nix 2.34.9 and Nixpkgs `1c872b8c508bbbfebc1b0b74777ff391ce0a574c`, a source build of Zotero 10.0.9 appeared to stop at `warning: - preview` during `zotero-document-worker-10.0.9-npm-deps`. The builder received another 2.58 MB over 20 seconds while the display stayed on that warning. A standalone run with the same `prefetch-npm-deps` binary and lockfile cached 62 tarballs in 55 seconds without printing download progress.

To exercise the fetch on a system where the outputs need to be built, run `nix build --no-link --print-build-logs github:NixOS/nixpkgs/1c872b8c508bbbfebc1b0b74777ff391ce0a574c#zotero`.

Please show a periodic count of completed downloads so users can tell the fetch is active.

OpenAI Codex assisted with diagnosis and drafting.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/589755
