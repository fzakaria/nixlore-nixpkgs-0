From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] onnxruntime: require macOS 13.3
Date: Wed, 17 Sep 2025 17:54:56 +0000
Message-ID: <443820.patch.ad66cc4d1648@nixpkgs.nixlore.dev>
In-Reply-To: <443820@nixpkgs.nixlore.dev>
References: <443820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443820/commits/ad66cc4d16483a77d860488e863b83e19989ff17
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the build fails with the system libc++ changes.
---
 pkgs/by-name/on/onnxruntime/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index c42ea8d90f08..2964c8a1ac37 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -17,8 +17,9 @@
   python3Packages,
   re2,
   zlib,
-  microsoft-gsl,
   protobuf,
+  microsoft-gsl,
+  darwinMinVersionHook,
   pythonSupport ? true,
   cudaSupport ? config.cudaSupport,
   ncclSupport ? config.cudaSupport,
@@ -149,7 +150,10 @@ effectiveStdenv.mkDerivation rec {
         nccl
       ]
     )
-  );
+  )
+  ++ lib.optionals effectiveStdenv.hostPlatform.isDarwin [
+    (darwinMinVersionHook "13.3")
+  ];
 
   nativeCheckInputs = [
     gtest
