From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codechecker: fix clang-tidy path resolution
Date: Mon, 26 Jan 2026 13:57:09 +0000
Message-ID: <484025.patch.6b7a42090534@nixpkgs.nixlore.dev>
In-Reply-To: <484025@nixpkgs.nixlore.dev>
References: <484025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484025/commits/6b7a420905342080bb863a44078b7997f5a45639
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously codechecker would resolve the symlink for clang-tidy which
points to clangd and would fail when calling the tool. Set
CC_ANALYZER_BIN to provide the direct path to clang-tidy.
---
 pkgs/by-name/co/codechecker/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/co/codechecker/package.nix b/pkgs/by-name/co/codechecker/package.nix
index 0ef2581ad3ad..a9061fad841e 100644
--- a/pkgs/by-name/co/codechecker/package.nix
+++ b/pkgs/by-name/co/codechecker/package.nix
@@ -99,15 +99,17 @@ python3Packages.buildPythonApplication rec {
   ];
 
   postInstall = ''
-    wrapProgram "$out/bin/CodeChecker" --prefix PATH : ${
-      lib.makeBinPath (
-        [ ]
-        ++ lib.optional withClang clang
-        ++ lib.optional withClangTools clang-tools
-        ++ lib.optional withCppcheck cppcheck
-        ++ lib.optional withGcc gcc
-      )
-    }
+    wrapProgram "$out/bin/CodeChecker" \
+      --prefix PATH : ${
+        lib.makeBinPath (
+          [ ]
+          ++ lib.optional withClang clang
+          ++ lib.optional withClangTools clang-tools
+          ++ lib.optional withCppcheck cppcheck
+          ++ lib.optional withGcc gcc
+        )
+      } \
+      ${lib.optionalString withClangTools "--set CC_ANALYZER_BIN clang-tidy:${lib.getExe' clang-tools "clang-tidy"}"}
   '';
 
   meta = {
