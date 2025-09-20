From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.triton: relax build-system CMake 4 dep
Date: Sat, 20 Sep 2025 00:55:02 +0000
Message-ID: <444483.patch.e2f256284983@nixpkgs.nixlore.dev>
In-Reply-To: <444483@nixpkgs.nixlore.dev>
References: <444483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444483/commits/e2f256284983b9d788f241130288c0b942f4c8b3
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simple substitution for now as it's not clear what should be done upstream.

Upstream issue: https://github.com/triton-lang/triton/issues/8245
---
 pkgs/development/python-modules/triton/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index c22016654700..894cd483ed63 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -62,8 +62,14 @@ buildPythonPackage rec {
   ];
 
   postPatch =
-    # Avoid downloading dependencies remove any downloads
+    # Allow CMake 4
+    # Upstream issue: https://github.com/triton-lang/triton/issues/8245
+    ''
+      substituteInPlace pyproject.toml \
+        --replace-fail "cmake>=3.20,<4.0" "cmake>=3.20"
     ''
+    # Avoid downloading dependencies remove any downloads
+    + ''
       substituteInPlace setup.py \
         --replace-fail "[get_json_package_info()]" "[]" \
         --replace-fail "[get_llvm_package_info()]" "[]" \
