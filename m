From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.schema-salad: fix build
Date: Mon, 23 Mar 2026 04:22:31 +0000
Message-ID: <502396.patch.5cdf4d741d33@nixpkgs.nixlore.dev>
In-Reply-To: <502396@nixpkgs.nixlore.dev>
References: <502396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502396/commits/5cdf4d741d337f0ac51dfa6196151a7d3896ed87
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/schema-salad/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/schema-salad/default.nix b/pkgs/development/python-modules/schema-salad/default.nix
index 17de4fa288ea..998600df3b67 100644
--- a/pkgs/development/python-modules/schema-salad/default.nix
+++ b/pkgs/development/python-modules/schema-salad/default.nix
@@ -33,10 +33,12 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace-fail 'pytest_runner + ["setuptools_scm>=8.0.4,<9"]' '["setuptools_scm"]'
+      --replace-fail 'pytest_runner + ["setuptools_scm>=8.0.4,<10"]' '["setuptools_scm"]' \
+      --replace-fail "ruamel.yaml >= 0.17.6, < 0.19" "ruamel.yaml"
     substituteInPlace pyproject.toml \
-      --replace-fail '"setuptools_scm[toml]>=8.0.4,<9"' '"setuptools_scm[toml]"' \
-      --replace-fail "mypy[mypyc]==1.17.0" "mypy"
+      --replace-fail '"setuptools_scm[toml]>=8.0.4,<10"' '"setuptools_scm[toml]"' \
+      --replace-fail "mypy[mypyc]==1.18.2" "mypy" \
+      --replace-fail "ruamel.yaml>=0.17.6, < 0.19" "ruamel-yaml"
     sed -i "/black>=/d" pyproject.toml
   '';
 
