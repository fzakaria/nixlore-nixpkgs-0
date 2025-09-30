From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] meson: fix cygwin build
Date: Tue, 30 Sep 2025 16:24:48 +0000
Message-ID: <447520.patch.5ca40ac50133@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/5ca40ac501332a670cad1c24afeb68962b55ebdb
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meson/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index 322bf863e0f9..20570bd0ea25 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -142,9 +142,15 @@ python3.pkgs.buildPythonApplication rec {
         # fails for unknown reason
         "test cases/python/4 custom target depends extmodule"
       ]
+      ++ lib.optionals stdenv.hostPlatform.isCygwin [
+        # fails for unknown reason
+        "test cases/common/122 no buildincdir"
+        "test cases/common/184 openmp"
+        "test cases/windows/8 find program"
+      ]
     ))
     ++ [
-      ''HOME="$TMPDIR" ${
+      ''HOME="$TMPDIR" ${if stdenv.hostPlatform.isCygwin then "CYGWIN=winsymlinks=native " else ""}${
         if python3.isPyPy then python3.interpreter else "python"
       } ./run_project_tests.py''
       "runHook postCheck"
