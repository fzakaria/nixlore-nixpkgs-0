From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cmake: Set CMAKE_FIND_PACKAGE_SORT_ORDER to avoid possible irreproducibility
Date: Fri, 25 Jul 2025 21:54:26 +0000
Message-ID: <428457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428457
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found via https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3120140709, https://stackoverflow.com/questions/72409928/cmake-find-packagex-version-always-selects-highest-version-of-x-if-multiple says:

> When breaking ties in that search procedure, it goes in **file system order**. This depends on your file system, so it's unspecified.

This suggests CMake build are actually always nondeterministic (depending on the build machine) in the presence of multiple versions.

Looks like nixpkgs should really set [`CMAKE_FIND_PACKAGE_SORT_ORDER`](https://cmake.org/cmake/help/v4.1/variable/CMAKE_FIND_PACKAGE_SORT_ORDER.html#variable:CMAKE_FIND_PACKAGE_SORT_ORDER).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428457
