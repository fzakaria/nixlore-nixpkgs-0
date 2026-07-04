From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iredis: 1.15.2 -> 1.16.1
Date: Sat, 04 Jul 2026 09:20:12 +0000
Message-ID: <538331.patch.cda195bdcbff@nixpkgs.nixlore.dev>
In-Reply-To: <538331@nixpkgs.nixlore.dev>
References: <538331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538331/commits/cda195bdcbffa872c903be5265993faabf1257e1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/laixintao/iredis/blob/v1.16.1/CHANGELOG.md

diff: https://github.com/laixintao/iredis/compare/v1.15.2...v1.16.1
(cherry picked from commit 22b0bb03262762fcb0405d8632311e3486ca9bf2)
---
 pkgs/by-name/ir/iredis/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ir/iredis/package.nix b/pkgs/by-name/ir/iredis/package.nix
index a8fbb956c9ef..c621cfac7acc 100644
--- a/pkgs/by-name/ir/iredis/package.nix
+++ b/pkgs/by-name/ir/iredis/package.nix
@@ -7,22 +7,20 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "iredis";
-  version = "1.15.2";
+  version = "1.16.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "laixintao";
     repo = "iredis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g/gQb9QOyfa7kyHCUZf/kLZRO5IE8389BUCYz8Sqr8o=";
+    hash = "sha256-m8XDNzHgMWBgcN3AyFlb8K/UNXbGhH4toKBiX5Q4/QY=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'packaging = "^23.0"' 'packaging = "*"' \
-      --replace-fail 'wcwidth = "0.1.9"' 'wcwidth = "*"' \
-      --replace-fail 'redis = "^5.0.0"' 'redis = "*"'
-  '';
+  pythonRelaxDeps = [
+    "packaging"
+    "redis"
+  ];
 
   nativeBuildInputs = with python3.pkgs; [
     poetry-core
@@ -37,7 +35,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     pygments
     python-dateutil
     redis
-    wcwidth
   ];
 
   nativeCheckInputs = with python3.pkgs; [
