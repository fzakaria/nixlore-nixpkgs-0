From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veridian: 0-unstable-2024-12-25 -> 0-unstable-2025-12-01
Date: Wed, 21 Jan 2026 17:00:22 +0000
Message-ID: <466822.r3688369961@nixpkgs.nixlore.dev>
In-Reply-To: <466822@nixpkgs.nixlore.dev>
References: <466822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466822#pullrequestreview-3688369961
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes and build results LGTM.
```console
> tree ./result
./result
└── bin
    └── veridian

2 directories, 1 file

> ./result/bin/veridian --help
veridian 0.1.0
A SystemVerilog/Verilog Language Server

USAGE:
    veridian

FLAGS:
    -h, --help       Prints help information
    -V, --version    Prints version information

> ./result/bin/veridian --version
veridian 0.1.0
```
I also recommend adding an `updateScript` in a separate PR.
This way, we can merge automated PRs from the nixpkgs-update bot by ourselves.

This script worked on my end:
```diff
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version=branch"
+        # Avoid using "nightly" tag: https://github.com/Mic92/nix-update/pull/430
+        "--version-regex=(0-unstable-.*)"
+      ];
+    };
+  };
```
(It shows an earlier date on my end: `s/0-unstable-2025-12-01/0-unstable-2025-11-30/`)

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 466822`
Commit: `bd3a48e3b2321eeb46192318075f4bd9d6bf9eb4`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- veridian

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- veridian

Reviewed-by: kachick <kachick@users.noreply.github.com>
