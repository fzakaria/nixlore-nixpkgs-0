From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unordered_dense: init at 4.5.0
Date: Wed, 10 Sep 2025 18:57:17 +0000
Message-ID: <441856.patch.3cf56fb1651e@nixpkgs.nixlore.dev>
In-Reply-To: <441856@nixpkgs.nixlore.dev>
References: <441856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441856/commits/3cf56fb1651ee665781c620b8eda6c239546ca9b
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/un/unordered_dense/package.nix | 32 +++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/un/unordered_dense/package.nix

diff --git a/pkgs/by-name/un/unordered_dense/package.nix b/pkgs/by-name/un/unordered_dense/package.nix
new file mode 100644
index 000000000000..4affe2192b69
--- /dev/null
+++ b/pkgs/by-name/un/unordered_dense/package.nix
@@ -0,0 +1,32 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "unordered-dense";
+  version = "4.5.0";
+
+  src = fetchFromGitHub {
+    owner = "martinus";
+    repo = "unordered_dense";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TfbW+Pu8jKS+2oKldA6sE4Xzt0R+VBPitGv89OWxUjs=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  meta = {
+    description = "Fast & densely stored hashmap and hashset based on robin-hood backward shift deletion";
+    homepage = "https://github.com/martinus/unordered_dense";
+    changelog = "https://github.com/martinus/unordered_dense/releases/tag/${finalAttrs.src.tag}";
+    maintainers = with lib.maintainers; [ marcin-serwin ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+  };
+})
