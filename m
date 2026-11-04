From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onnxruntime: explicitly disable telemetry
Date: Wed, 04 Nov 2026 18:34:53 +0000
Message-ID: <583276.patch.5ea991869aef@nixpkgs.nixlore.dev>
In-Reply-To: <583276@nixpkgs.nixlore.dev>
References: <583276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583276/commits/5ea991869aef1e0c23644436dd3066d6c83445f7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onnxruntime/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index ee6e42c45723..28c3e21cc775 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -298,6 +298,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "onnxruntime_USE_MIGRAPHX" rocmSupport)
     (lib.cmakeBool "onnxruntime_USE_COREML" coremlSupport)
     (lib.cmakeBool "onnxruntime_ENABLE_LTO" (!cudaSupport || cudaPackages.cudaOlder "12.8"))
+    (lib.cmakeBool "onnxruntime_USE_TELEMETRY" false)
     # GCC 16 implemented P0952R2, which changes the output of libstdc++'s
     # std::generate_canonical. Some of onnxruntime('s tests) rely on this old
     # behavior, so we restore the old behavior with the provided macro. Based
