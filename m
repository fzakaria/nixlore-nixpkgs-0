From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rusk: init at 0.7.3
Date: Mon, 18 Aug 2025 00:08:38 +0000
Message-ID: <434586.patch.0c593116bce7@nixpkgs.nixlore.dev>
In-Reply-To: <434586@nixpkgs.nixlore.dev>
References: <434586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434586/commits/0c593116bce7fc50a9ae28de22d6e95672a0b04c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rusk/package.nix | 44 ++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ru/rusk/package.nix

diff --git a/pkgs/by-name/ru/rusk/package.nix b/pkgs/by-name/ru/rusk/package.nix
new file mode 100644
index 000000000000..a904c944b28b
--- /dev/null
+++ b/pkgs/by-name/ru/rusk/package.nix
@@ -0,0 +1,44 @@
+{
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rusk";
+  version = "0.7.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tagirov";
+    repo = "rusk";
+    tag = finalAttrs.version;
+    hash = "sha256-KIi37AxDLBO2rHd+kAaQAz2Wbr+FYscrRmPsy1x6QeY=";
+  };
+
+  cargoHash = "sha256-LxlGC+pJ+gxklUZ/uGwlSDkDWNetFJQNUco/VADWpv4=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion completions/rusk.{bash,fish,zsh}
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Minimal terminal task manager";
+    homepage = "https://github.com/tagirov/rusk";
+    changelog = "https://github.com/tagirov/rusk/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "rusk";
+  };
+})
