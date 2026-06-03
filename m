From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] onnxruntime: always enable RTTI with OpenVINO
Date: Wed, 03 Jun 2026 20:03:53 +0000
Message-ID: <527714.patch.34b22c7d81dd@nixpkgs.nixlore.dev>
In-Reply-To: <527714@nixpkgs.nixlore.dev>
References: <527714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527714/commits/34b22c7d81ddc6b158c4b97bc6f3d6a71b92ed26
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needed for `{ openvinoSupport = true; pythonSupport = false; }`
---
 pkgs/by-name/on/onnxruntime/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index 9f0668874d96..01bd2b82e828 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -310,6 +310,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       effectiveStdenv.hostPlatform.system == "x86_64-linux"
     ))
     (lib.cmakeFeature "OpenVINO_DIR" "${lib.getDev openvino}/runtime/cmake")
+    # RTTI is disabled in default non-python builds (https://onnxruntime.ai/docs/build/custom.html#basic),
+    # but disabling it with OpenVINO will fail with `error: cannot use 'typeid' with '-fno-rtti'`
+    (lib.cmakeBool "onnxruntime_DISABLE_RTTI" false)
   ]
   ++ lib.optionals pythonSupport [
     (lib.cmakeBool "onnxruntime_ENABLE_PYTHON" true)
