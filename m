From: "jamesbrink" <jamesbrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nxv: enable darwin local networking for tests
Date: Tue, 06 Jan 2026 04:34:58 +0000
Message-ID: <477355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477355
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes test failures on darwin by enabling `__darwinAllowLocalNetworking`.

The tests use mockito to create a local HTTP mock server, which needs to bind to localhost. Without this flag, the darwin sandbox blocks the connection causing 11 tests to fail.

Fixes: https://github.com/jamesbrink/nxv/issues/16

---
GitHub: https://github.com/NixOS/nixpkgs/pull/477355
base-commit: 91fe5b9c7e2fe8af311aa7cd0adb7d93b2d65bce
