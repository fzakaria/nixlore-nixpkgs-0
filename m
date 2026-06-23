From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python3Packages.matplotlib: relax setuptools-scm constraint
Date: Tue, 23 Jun 2026 11:45:27 +0000
Message-ID: <534560.patch.2b080788e217@nixpkgs.nixlore.dev>
In-Reply-To: <534560@nixpkgs.nixlore.dev>
References: <534560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534560/commits/2b080788e2178808fbb42674fbef8daae9aedebe
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per their upstream comment this is fine for downstream distributors, as
it only breaks editable installs for them.
---
 pkgs/development/python-modules/matplotlib/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index eed032805c76..20a63ca43387 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -95,6 +95,9 @@ buildPythonPackage (finalAttrs: {
     ''
     + ''
       patchShebangs tools
+
+      substituteInPlace pyproject.toml \
+        --replace-fail "setuptools_scm>=7,<10" "setuptools_scm"
     ''
     + lib.optionalString (stdenv.hostPlatform.isLinux && interactive) ''
       # fix paths to libraries in dlopen calls (headless detection)
