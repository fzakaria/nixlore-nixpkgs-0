From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.daft: fix pyav 19 compat
Date: Thu, 08 Oct 2026 05:40:31 +0000
Message-ID: <571616.patch.7f9765563709@nixpkgs.nixlore.dev>
In-Reply-To: <571616@nixpkgs.nixlore.dev>
References: <571616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571616/commits/7f9765563709fd322c33503100f7de07ea7fd5d9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/daft/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/daft/default.nix b/pkgs/development/python-modules/daft/default.nix
index 4dad1111c206..cbb957fa85b3 100644
--- a/pkgs/development/python-modules/daft/default.nix
+++ b/pkgs/development/python-modules/daft/default.nix
@@ -113,6 +113,11 @@ buildPythonPackage (finalAttrs: {
       --replace-fail \
         'chunks.into_remainder()' \
         'Some(chunks.into_remainder())'
+  ''
+  # PyAV in 19.0 removed the metadata_encoding argument and now always encodes as UTF8 with surrogateescape
+  + ''
+    substituteInPlace daft/file/video.py \
+      --replace-fail ', metadata_encoding="utf-8"' ""
   '';
 
   nativeBuildInputs = [
