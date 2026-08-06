From: "Melody Kelly" <melody@melody.blue>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onnxruntime: align openvino support with onnxruntime package
Date: Thu, 06 Aug 2026 11:36:54 +0000
Message-ID: <549851.patch.a939c27ea7df@nixpkgs.nixlore.dev>
In-Reply-To: <549851@nixpkgs.nixlore.dev>
References: <549851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549851/commits/a939c27ea7df33958a056a6f23e887ae452891dd
X-GitHub-Login: ZeroEcks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onnxruntime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onnxruntime/default.nix b/pkgs/development/python-modules/onnxruntime/default.nix
index 3e33769956f1..a004a2276aeb 100644
--- a/pkgs/development/python-modules/onnxruntime/default.nix
+++ b/pkgs/development/python-modules/onnxruntime/default.nix
@@ -77,8 +77,8 @@ buildPythonPackage {
     ++ lib.optionals onnxruntime.passthru.ncclSupport [
       nccl # libnccl.so.XX
     ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ openvino ]
-  );
+  )
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ openvino ];
 
   dependencies = [
     coloredlogs
