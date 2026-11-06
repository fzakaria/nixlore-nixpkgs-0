From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onnxruntime: explicitly disable telemetry
Date: Fri, 06 Nov 2026 05:43:24 +0000
Message-ID: <583875.patch.aac3ff210177@nixpkgs.nixlore.dev>
In-Reply-To: <583875@nixpkgs.nixlore.dev>
References: <583875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583875/commits/aac3ff2101776c9eeb995d74aae3296a29f129a8
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onnxruntime/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index ee6e42c45723..07ef60ed7bf0 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -304,6 +304,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     # on a fix suggested by upstream at
     # https://github.com/microsoft/onnxruntime/pull/31346#issuecomment-5688923246
     (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-D_GLIBCXX_USE_OLD_GENERATE_CANONICAL")
+    # https://github.com/microsoft/onnxruntime/blob/main/docs/Privacy.md#private-builds
+    (lib.cmakeBool "onnxruntime_USE_TELEMETRY" false)
   ]
   ++ lib.optionals openvinoSupport [
     (lib.cmakeBool "onnxruntime_USE_OPENVINO" true)
