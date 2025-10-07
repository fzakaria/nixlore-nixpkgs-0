From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_python3Packages.pystd:_0.17.0_=E2=86=92_0.18.0?=
Date: Tue, 07 Oct 2025 16:20:43 +0000
Message-ID: <449557.patch.60a5dfd9529b@nixpkgs.nixlore.dev>
In-Reply-To: <449557@nixpkgs.nixlore.dev>
References: <449557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449557/commits/60a5dfd9529b764daec4769757ef9b11c1616aa7
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
- Support for Python 3.14
- Deprecate the `read_size` and `write_size` parameters of `ZstdFile` and `SeekableZstdFile`
- Deprecate `richmem_compress` and `RichMemZstdCompressor`
- Rework documentation to suggest using `compression.zstd` from Python stdlib, and provide a migration guide
- Include the `zstd` library license in package distributions

https://github.com/Rogdham/pyzstd/blob/0.18.0/CHANGELOG.md
---
 pkgs/development/python-modules/pyzstd/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
index fac7f269a108..6f5393fa7a7b 100644
--- a/pkgs/development/python-modules/pyzstd/default.nix
+++ b/pkgs/development/python-modules/pyzstd/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pyzstd";
-  version = "0.17.0";
+  version = "0.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Rogdham";
     repo = "pyzstd";
     tag = version;
-    hash = "sha256-PICYdB/xu/q2wjbkF2nziZt8z8PmzJ5eM+Yq0rpLfEU=";
+    hash = "sha256-15+GqJ/AMYs1R9ywo+muNVVbPkkzTMj//Zn/PPI+MCI=";
   };
 
   postPatch = ''
@@ -26,6 +26,9 @@ buildPythonPackage rec {
     # required for Python 3.9 under Windows
     substituteInPlace pyproject.toml \
         --replace-fail '"setuptools>=64,<74"' '"setuptools"'
+
+    # pyzst needs a copy of upstream zstd's license
+    ln -s ${zstd-c.src}/LICENSE zstd
   '';
 
   nativeBuildInputs = [
