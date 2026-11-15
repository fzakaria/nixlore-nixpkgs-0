From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytest-cov: drop unused dependency on `tomli`
Date: Sun, 15 Nov 2026 03:50:22 +0000
Message-ID: <588460.patch.ae089e342197@nixpkgs.nixlore.dev>
In-Reply-To: <588460@nixpkgs.nixlore.dev>
References: <588460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588460/commits/ae089e342197b3fdba37038d017337b50b962193
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was added in
<https://github.com/nixos/nixpkgs/commit/0d2625632bf1595ae06fe5b453d6e22a5e6ea950>, without much explanation why.
As far as I can tell, pytest-cov does not depend on tomli and never did. It *does*
[depend on `coverage[toml]`](https://github.com/pytest-dev/pytest-cov/blob/v7.1.0/pyproject.toml#L49),
which [used to depend on `tomli`](https://github.com/coveragepy/coveragepy/blob/7.17.3/setup.py#L185-L188),
so maybe this was an awkward way of expressing that dependency?

Regardless, neither `pytest-cov` nor `coverage[toml]` depend on `tomli`
right now, so let's drop it.
---
 pkgs/development/python-modules/pytest-cov/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-cov/default.nix b/pkgs/development/python-modules/pytest-cov/default.nix
index 93136177d54b..1c2c8779b777 100644
--- a/pkgs/development/python-modules/pytest-cov/default.nix
+++ b/pkgs/development/python-modules/pytest-cov/default.nix
@@ -7,7 +7,6 @@
   hatchling,
   hatch-fancy-pypi-readme,
   toml,
-  tomli,
 }:
 
 buildPythonPackage rec {
@@ -31,7 +30,6 @@ buildPythonPackage rec {
   dependencies = [
     coverage
     toml
-    tomli
   ];
 
   # xdist related tests fail with the following error
