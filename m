From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.torch: remove unused PYTHON_SIX_SOURCE_DIR
Date: Sat, 12 Sep 2026 22:41:48 +0000
Message-ID: <562708.patch.9ffb8e272ded@nixpkgs.nixlore.dev>
In-Reply-To: <562708@nixpkgs.nixlore.dev>
References: <562708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562708/commits/9ffb8e272ded5a0b0013b1bd0896e6a99a927c2f
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/source/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 808d6a9780a4..6338d3194b8c 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -372,8 +372,8 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     substituteInPlace third_party/NNPACK/CMakeLists.txt \
       --replace-fail "PYTHONPATH=" 'PYTHONPATH=$ENV{PYTHONPATH}:'
   ''
-  # flag from cmakeFlags doesn't work, not clear why
-  # setting it at the top of NNPACK's own CMakeLists does
+  # NNPACK does not respect PYTHON_SIX_SOURCE_DIR set from environment variable
+  # instead set it at the top of NNPACK's own CMakeLists.txt file
   + ''
     sed -i '2s;^;set(PYTHON_SIX_SOURCE_DIR ${six.src})\n;' third_party/NNPACK/CMakeLists.txt
   ''
@@ -517,7 +517,6 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   };
 
   cmakeFlags = [
-    (lib.cmakeFeature "PYTHON_SIX_SOURCE_DIR" "${six.src}")
     # (lib.cmakeBool "CMAKE_FIND_DEBUG_MODE" true)
   ]
   ++ lib.optionals cudaSupport [
