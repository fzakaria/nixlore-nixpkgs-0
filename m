From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.curated-tokenizers: fix build with gcc15
Date: Wed, 31 Dec 2025 11:19:26 +0000
Message-ID: <475567.patch.d8623588cbd6@nixpkgs.nixlore.dev>
In-Reply-To: <475567@nixpkgs.nixlore.dev>
References: <475567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475567/commits/d8623588cbd64bf981cfe14dccdb818b7694a3a0
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/curated-tokenizers/default.nix            | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/curated-tokenizers/default.nix b/pkgs/development/python-modules/curated-tokenizers/default.nix
index 991e8e720f7c..fd4a4888bca7 100644
--- a/pkgs/development/python-modules/curated-tokenizers/default.nix
+++ b/pkgs/development/python-modules/curated-tokenizers/default.nix
@@ -21,6 +21,11 @@ buildPythonPackage rec {
     fetchSubmodules = true;
   };
 
+  # Fix gcc15 build failures due to missing <cstdint>
+  postPatch = ''
+    sed -i '1i #include <cstdint>' sentencepiece/src/sentencepiece_processor.h
+  '';
+
   build-system = [
     cython
     setuptools
