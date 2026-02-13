From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/25] hdfview: move env variable(s) into env for structuredAttrs
Date: Fri, 13 Feb 2026 11:02:06 +0000
Message-ID: <490081.patch.8ec2689172b7@nixpkgs.nixlore.dev>
In-Reply-To: <490081@nixpkgs.nixlore.dev>
References: <490081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490081/commits/8ec2689172b7d37a753486fce82fc231d18d842b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdfview/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hd/hdfview/package.nix b/pkgs/by-name/hd/hdfview/package.nix
index d1a0a43f2c38..987d3ba3a6ac 100644
--- a/pkgs/by-name/hd/hdfview/package.nix
+++ b/pkgs/by-name/hd/hdfview/package.nix
@@ -40,8 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
     stripJavaArchivesHook
   ];
 
-  HDFLIBS = (hdf4.override { javaSupport = true; }).out;
-  HDF5LIBS = (hdf5.override { javaSupport = true; }).out;
+  env = {
+    HDFLIBS = (hdf4.override { javaSupport = true; }).out;
+    HDF5LIBS = (hdf5.override { javaSupport = true; }).out;
+  };
 
   buildPhase =
     let
