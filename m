From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] testers.testMetaPkgConfig: make output a bash comment
Date: Sat, 22 Aug 2026 20:32:25 +0000
Message-ID: <555503.patch.11febf597b1a@nixpkgs.nixlore.dev>
In-Reply-To: <555503@nixpkgs.nixlore.dev>
References: <555503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555503/commits/11febf597b1aad0f4154b2fdfcd59a2bc82340e8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package's output is a single file and is treated as a setup hook in
activatePackage in stdenv, which means it's sourced as bash file when
you try to build something like

```
pkgs.mkShell { packages = [ pkgs.ncurses pkgs.ncurses.tests.pkg-config ]; }
```

This will throw an error on

```
/nix/store/...-check-meta-pkg-config-modules-for-ncurses-6.6: line 1: found: command not found
```

Loading a tester derivation in a mkShell maybe doesn't make much sense,
but it's what happens under the hood when I tried to run
`nixpkgs-review --package ncurses --package ncurses.tests.pkg-config`,
which I think is a legitimate command / use case. This blocks getting into the review shell
and posting a result to GitHub.

Slightly tweaking the output of the tester so that it is "valid bash code"
can fix this use case.
---
 pkgs/build-support/testers/testMetaPkgConfig/tester.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/testers/testMetaPkgConfig/tester.nix b/pkgs/build-support/testers/testMetaPkgConfig/tester.nix
index 1dd526385738..0052ec19908e 100644
--- a/pkgs/build-support/testers/testMetaPkgConfig/tester.nix
+++ b/pkgs/build-support/testers/testMetaPkgConfig/tester.nix
@@ -14,5 +14,5 @@ runCommand "check-meta-pkg-config-modules-for-${package.name}"
     dependsOn = testers.hasPkgConfigModules { inherit package; };
   }
   ''
-    echo "found all of ${toString package.meta.pkgConfigModules}" > "$out"
+    echo "# found all of ${toString package.meta.pkgConfigModules}" > "$out"
   ''
