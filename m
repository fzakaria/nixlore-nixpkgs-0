From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] parquet-tools: drop patch for disabled test
Date: Sat, 25 Jul 2026 17:18:09 +0000
Message-ID: <545690.patch.a06da98c107f@nixpkgs.nixlore.dev>
In-Reply-To: <545690@nixpkgs.nixlore.dev>
References: <545690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545690/commits/a06da98c107f30e1b6bbb10323a6ae5e70d94a38
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parquet-tools/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/pa/parquet-tools/package.nix b/pkgs/by-name/pa/parquet-tools/package.nix
index b5d616a7f85e..86690ca5339e 100644
--- a/pkgs/by-name/pa/parquet-tools/package.nix
+++ b/pkgs/by-name/pa/parquet-tools/package.nix
@@ -24,13 +24,6 @@ python3Packages.buildPythonApplication rec {
     ./moto5.patch
   ];
 
-  postPatch = ''
-    substituteInPlace tests/test_inspect.py \
-      --replace "parquet-cpp-arrow version 5.0.0" "parquet-cpp-arrow version ${python3Packages.pyarrow.version}" \
-      --replace "serialized_size: 2222" "serialized_size: 2221" \
-      --replace "format_version: 1.0" "format_version: 2.6"
-  '';
-
   pythonRelaxDeps = [
     "pandas"
     "tabulate"
