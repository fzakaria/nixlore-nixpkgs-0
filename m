From: "kpbaks" <kristoffer.pbs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sjq: init at 0.4.0
Date: Fri, 27 Nov 2026 08:59:37 +0000
Message-ID: <594025.patch.c213b63b52de@nixpkgs.nixlore.dev>
In-Reply-To: <594025@nixpkgs.nixlore.dev>
References: <594025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594025/commits/c213b63b52de94583c2e01573cc523ec883732e9
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/simdjson/sjq

Assisted-by: nix-init
---
 pkgs/by-name/sj/sjq/package.nix | 54 +++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/sj/sjq/package.nix

diff --git a/pkgs/by-name/sj/sjq/package.nix b/pkgs/by-name/sj/sjq/package.nix
new file mode 100644
index 000000000000..857a8219c21c
--- /dev/null
+++ b/pkgs/by-name/sj/sjq/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  simdjson,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sjq";
+  version = "0.4.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "simdjson";
+    repo = "sjq";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PtAehlzVBpQ/2vkGUgKS0zlsRvSoC4w8W/NLPK8xg6c=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    simdjson
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "SJQ_SYSTEM_SIMDJSON" true)
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast JSON processing from the command line with simdjson";
+    homepage = "https://simdjson.github.io/sjq/";
+    downloadPage = "https://github.com/simdjson/sjq";
+    changelog = "https://github.com/simdjson/sjq/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "sjq";
+    platforms = lib.platforms.all;
+  };
+})
