From: "Pavel Borzenkov" <pavel@borzenkov.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghr-cli: init at 0.8.1
Date: Thu, 28 May 2026 10:59:49 +0000
Message-ID: <525169.patch.3f2566326544@nixpkgs.nixlore.dev>
In-Reply-To: <525169@nixpkgs.nixlore.dev>
References: <525169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525169/commits/3f256632654411e17d3ba6d02a7f529bbc7c9a5a
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/chenyukang/ghr
---
 pkgs/by-name/gh/ghr-cli/package.nix | 38 +++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/gh/ghr-cli/package.nix

diff --git a/pkgs/by-name/gh/ghr-cli/package.nix b/pkgs/by-name/gh/ghr-cli/package.nix
new file mode 100644
index 000000000000..67d0ae0a7b34
--- /dev/null
+++ b/pkgs/by-name/gh/ghr-cli/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  gitMinimal,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ghr-cli";
+  version = "0.8.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "chenyukang";
+    repo = "ghr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lo8a5EhLslqjnUG/xM8XFU1x1Eam47lFD8KRMzuCSD4=";
+  };
+
+  cargoHash = "sha256-PtnQVdW9yC2309047PFt/HXV1QyqNttZ0zJ8hocLRAo=";
+
+  passthru.updateScript = nix-update-script { };
+
+  nativeCheckInputs = [
+    gitMinimal
+  ];
+
+  meta = {
+    description = "Fast terminal workspace for staying on top of GitHub";
+    homepage = "https://catcoding.me/ghr/";
+    changelog = "https://github.com/chenyukang/ghr/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pborzenkov ];
+    mainProgram = "ghr";
+  };
+})
