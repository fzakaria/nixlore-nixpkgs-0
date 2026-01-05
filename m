From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytorch-tokenizers: fix build by patching sentencepiece src
Date: Mon, 05 Jan 2026 09:23:54 +0000
Message-ID: <477087.patch.164d25093295@nixpkgs.nixlore.dev>
In-Reply-To: <477087@nixpkgs.nixlore.dev>
References: <477087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477087/commits/164d2509329536e7cb5ce2d80bb25ba63d1f3528
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../add-missing-cstdint-sentencepiece.patch         | 13 +++++++++++++
 .../python-modules/pytorch-tokenizers/default.nix   |  2 ++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytorch-tokenizers/add-missing-cstdint-sentencepiece.patch

diff --git a/pkgs/development/python-modules/pytorch-tokenizers/add-missing-cstdint-sentencepiece.patch b/pkgs/development/python-modules/pytorch-tokenizers/add-missing-cstdint-sentencepiece.patch
new file mode 100644
index 000000000000..95556a83da45
--- /dev/null
+++ b/pkgs/development/python-modules/pytorch-tokenizers/add-missing-cstdint-sentencepiece.patch
@@ -0,0 +1,13 @@
+Submodule third-party/sentencepiece contains modified content
+diff --git a/third-party/sentencepiece/src/sentencepiece_processor.h b/third-party/sentencepiece/src/sentencepiece_processor.h
+index dd3f092..553fbff 100644
+--- a/third-party/sentencepiece/src/sentencepiece_processor.h
++++ b/third-party/sentencepiece/src/sentencepiece_processor.h
+@@ -16,6 +16,7 @@
+ #define SENTENCEPIECE_PROCESSOR_H_
+ 
+ #include <cstring>
++#include <cstdint>
+ #include <memory>
+ #include <string>
+ #include <string_view>
diff --git a/pkgs/development/python-modules/pytorch-tokenizers/default.nix b/pkgs/development/python-modules/pytorch-tokenizers/default.nix
index e87b613b887a..10f2835577f5 100644
--- a/pkgs/development/python-modules/pytorch-tokenizers/default.nix
+++ b/pkgs/development/python-modules/pytorch-tokenizers/default.nix
@@ -45,6 +45,8 @@ buildPythonPackage rec {
     (replaceVars ./dont-fetch-pybind11.patch {
       pybind11 = pybind11-src;
     })
+    # error: ‘uint32_t’ does not name a type
+    ./add-missing-cstdint-sentencepiece.patch
   ];
 
   postPatch = ''
