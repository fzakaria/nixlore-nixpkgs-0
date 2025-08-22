From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest: don't wrap binaries
Date: Fri, 22 Aug 2025 02:08:59 +0000
Message-ID: <435749.patch.84dced5a94ed@nixpkgs.nixlore.dev>
In-Reply-To: <435749@nixpkgs.nixlore.dev>
References: <435749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435749/commits/84dced5a94ed901362dc6e285d0ac0c08ba671ff
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary to avoid problems like
https://git.lix.systems/lix-project/lix/issues/964 where pytest cannot
be recursively invoked. Unfortunately due to various Nix limitations,
tooling problems (https://github.com/Mic92/nixpkgs-review/issues/554),
and performance issues, I have absolutely no clue how I can meaningfully
test this aside from kind of yoloing it into staging.

https://github.com/NixOS/nixpkgs/issues/435069
---
 pkgs/development/python-modules/pytest/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pytest/default.nix b/pkgs/development/python-modules/pytest/default.nix
index 17d42090876c..81599579f703 100644
--- a/pkgs/development/python-modules/pytest/default.nix
+++ b/pkgs/development/python-modules/pytest/default.nix
@@ -76,6 +76,9 @@ buildPythonPackage rec {
   '';
 
   doCheck = false;
+  # FIXME(jade): perhaps this should be the default?
+  # https://github.com/NixOS/nixpkgs/issues/435069
+  dontWrapPythonPrograms = true;
   passthru.tests.pytest = callPackage ./tests.nix { };
 
   # Remove .pytest_cache when using py.test in a Nix build
