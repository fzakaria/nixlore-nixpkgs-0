From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python3Packages.torch-c-dlpack-ext: fix version
Date: Wed, 05 Aug 2026 11:40:30 +0000
Message-ID: <549501.patch.4607700ae7d0@nixpkgs.nixlore.dev>
In-Reply-To: <549501@nixpkgs.nixlore.dev>
References: <549501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549501/commits/4607700ae7d046ac9b8612dd25526c99d9ade8fc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/torch-c-dlpack-ext/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torch-c-dlpack-ext/default.nix b/pkgs/development/python-modules/torch-c-dlpack-ext/default.nix
index 1afa0a082cef..e7af468208f8 100644
--- a/pkgs/development/python-modules/torch-c-dlpack-ext/default.nix
+++ b/pkgs/development/python-modules/torch-c-dlpack-ext/default.nix
@@ -12,7 +12,9 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "torch-c-dlpack-ext";
-  inherit (apache-tvm-ffi) version src;
+  # This addon lives in the tvm-ffi repository, but is versioned independently
+  version = "0.1.5";
+  inherit (apache-tvm-ffi) src;
   pyproject = true;
   __structuredAttrs = true;
 
