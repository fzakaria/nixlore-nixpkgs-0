From: "mrdavidlaing" <mrdavidlaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] busybox: 1.36.1 -> 1.37.0
Date: Thu, 11 Dec 2025 21:29:22 +0000
Message-ID: <469979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469979
X-GitHub-Login: mrdavidlaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Update busybox from 1.36.1 to 1.37.0.

This removes the backported CVE patches that are now included upstream in 1.37.0:
- CVE-2022-28391 (sockaddr2str/nslookup printable character sanitization)
- CVE-2022-48174 (shell segfault on malformed input)
- CVE-2023-42363, CVE-2023-42364, CVE-2023-42365, CVE-2023-42366 (awk use-after-free and parsing fixes)
- tar TOCTOU symlink race condition

Adds `fix-aarch64-sha1.patch` to fix aarch64-linux build failure where `sha1_process_block64_shaNI` is x86-specific and needs architecture guards. See [upstream discussion](https://lists.busybox.net/pipermail/busybox/2024-September/090943.html).

Release notes: https://busybox.net/news.html

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
- Tested, as applicable:
  - [x] NixOS tests
  - [x] Package tests at `passthru.tests`
- [x] Ran `nixpkgs-review` on this PR
- [x] Tested basic functionality of binary (`busybox --help`)
- [x] Tested bootstrap tools build (`nix-build pkgs/stdenv/linux/make-bootstrap-tools.nix -A test`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/469979
base-commit: 41d38fa8e4cdc9eaa5ae8af5b7fd61ee1fd4bf57
