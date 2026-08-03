From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] meson: respect NIX_BUILD_CORES in tests
Date: Mon, 03 Aug 2026 00:20:50 +0000
Message-ID: <548621.patch.9bdf09b40d0f@nixpkgs.nixlore.dev>
In-Reply-To: <548621@nixpkgs.nixlore.dev>
References: <548621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548621/commits/9bdf09b40d0fbc77ee4f56a21e68eef898307319
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meson/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index 700d7949f386..30727c12b71b 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -122,6 +122,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
           'test cases/native/8 external program shebang parsing/script.int.in' \
           'test cases/common/274 customtarget exe for test/generate.py' \
             --replace-fail /usr/bin/env ${lib.getExe' coreutils "env"}
+        substituteInPlace run_project_tests.py \
+          --replace-fail "multiprocessing.cpu_count()" "int(os.environ['NIX_BUILD_CORES'])"
       ''
     ]
     # Remove problematic tests
