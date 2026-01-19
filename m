From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.lxml: fix cross-compilation
Date: Mon, 19 Jan 2026 00:32:40 +0000
Message-ID: <481481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481481
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than relying on lxml's build system to find its dependencies by path, use the pkg-config hook.  This makes cross-compilation work, as otherwise the build will attempt to link build platform libs while making host platform outputs.

## Things done

Built on powerpc64le-linux for powerpc64le-linux and armv7l-linux hosts.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/481481
base-commit: 670354badfb84fd7d6774e85ddda3da95e275625
