From: "spk" <spk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] php85Extensions.grpc: unbreak for PHP 8.5
Date: Mon, 27 Apr 2026 12:48:45 +0000
Message-ID: <514008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514008
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

grpc 1.80.0 supports PHP 8.5. Remove the `broken = lib.versionAtLeast php.version "8.5"` flag.

The `broken` flag was added in https://github.com/NixOS/nixpkgs/pull/481104 when PHP 8.5 was initialized at 8.5.2, at which point grpc was still on 1.76.0 and used `zend_exception_get_default()` which was removed in PHP 8.5.

The C library was updated to 1.80.0 in https://github.com/NixOS/nixpkgs/pull/505044 which includes the PHP 8.5 compatibility fix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/514008
base-commit: 009472a6ae61e12e1e92e1484f10fcf600b76d39
