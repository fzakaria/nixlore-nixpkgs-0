From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to proceed with ponyc
Date: Mon, 06 Jul 2026 21:25:17 +0000
Message-ID: <539080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539080
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Greetings Fellow Maintainers of ponyc: @kamilchm @numinit 

With the --linker flag removed and as of today the build system being replaced by cmake, now seems as good a time as ever to discuss how to proceed.

There are three main options:

1. We can continue to patch ponyc (genexe.cc) et al, re-insert the --linker flag and continue as before.
2. We could use the internal linker (I have this working already with the only patch required to specify the dynamic linker).
3. We can delegate to the wrapper.  Run ponyc to --pass=obj, and then have a wrapper script call clang as the linker.

Anyone have any strong feelings about the direction we should take before I start working on the package.nix rewrite?


Red

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539080
