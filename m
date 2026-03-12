From: "mingww64" <mingww64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ceph: fix build on python 3.11/boost 1.89 incompatibility (surgical fix)
Date: Thu, 12 Mar 2026 00:57:20 +0000
Message-ID: <499100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499100
X-GitHub-Login: mingww64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ceph 19 (Squid) currently pins its Python environment to Python 3.11. A recent update in Nixpkgs upgraded Sphinx to 9.1.0, which dropped support for Python 3.11, causing an evaluation-time crash for `ceph`. Additionally, the recent Boost 1.89 update broke the older Arrow 19 library used by Ceph.

This PR implements a **surgical fix**:
1. Overrides `sphinx` to be enabled **only** within Ceph's internal Python 3.11 environment. This unblocks Ceph's evaluation without triggering a mass rebuild of the rest of the Nixpkgs Python ecosystem.
2. Forces `boost183` for `ceph-arrow-cpp` and `thrift` to maintain compatibility with the requirements of Ceph 19.
3. Fixes syntax errors and cleans up unused arguments in the Ceph package definition.

Fixes the error: `error: sphinx-9.1.0 not supported for interpreter python3.11`
Fixes Boost version mismatch for `arrow-cpp` @ 19.x.

This approach avoids rebuilding ~32,000 packages.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/499100
base-commit: 75f082f9c20742e4be8bb92c37e5f0f343aab1a5
