From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.importCargoLock.maturin: unbreak
Date: Thu, 13 Aug 2026 19:06:43 +0000
Message-ID: <552378.patch.e3a9e9ff3706@nixpkgs.nixlore.dev>
In-Reply-To: <552378@nixpkgs.nixlore.dev>
References: <552378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552378/commits/e3a9e9ff37063095200a42d395aeae23392e937b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/341694350
---
 pkgs/by-name/ma/maturin/pyo3-test/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maturin/pyo3-test/default.nix b/pkgs/by-name/ma/maturin/pyo3-test/default.nix
index d0ea229176d8..75d0ae5f8648 100644
--- a/pkgs/by-name/ma/maturin/pyo3-test/default.nix
+++ b/pkgs/by-name/ma/maturin/pyo3-test/default.nix
@@ -13,12 +13,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "word-count";
-  version = "0.28.2";
+  # https://github.com/PyO3/pyo3/blob/v0.28.2/examples/word-count/pyproject.toml
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "PyO3";
     repo = "pyo3";
-    tag = "v${finalAttrs.version}";
+    tag = "v0.28.2";
     hash = "sha256-Jg+eni7I0jVUFViWbgj5F094ksvyuvF4mdgGzh0PMaQ=";
   };
 
