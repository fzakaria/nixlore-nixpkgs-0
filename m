From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clippy-copy: init at 1.6.1
Date: Wed, 29 Oct 2025 21:27:07 +0000
Message-ID: <456824.patch.d794a1237fa9@nixpkgs.nixlore.dev>
In-Reply-To: <456824@nixpkgs.nixlore.dev>
References: <456824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456824/commits/d794a1237fa95e20dbecfc26388236d3e5ee64c5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clippy-copy/package.nix | 47 +++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/cl/clippy-copy/package.nix

diff --git a/pkgs/by-name/cl/clippy-copy/package.nix b/pkgs/by-name/cl/clippy-copy/package.nix
new file mode 100644
index 000000000000..83732143334d
--- /dev/null
+++ b/pkgs/by-name/cl/clippy-copy/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "clippy-copy";
+  version = "1.6.1";
+
+  src = fetchFromGitHub {
+    owner = "neilberkman";
+    repo = "clippy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gwhhH/b2Y8rqjFx2136xirZo0TFOO6Y3Vz6qGOf5Zog=";
+  };
+
+  vendorHash = "sha256-9za2KDUB4txYhJo0ezbLk6h8g6EYnxJhWWjzes+5IIg=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/neilberkman/clippy/cmd/internal/common.Version=${finalAttrs.version}"
+    "-X=github.com/neilberkman/clippy/cmd/internal/common.Commit=${finalAttrs.src.tag}"
+    "-X=github.com/neilberkman/clippy/cmd/internal/common.Date=1970-01-01T00:00:00Z"
+  ];
+
+  doCheck = false; # Tests won't run in build environment
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Clipboard tool supporting both text and binary files";
+    homepage = "https://github.com/neilberkman/clippy";
+    changelog = "https://github.com/neilberkman/clippy/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "clippy";
+    platforms = lib.platforms.darwin;
+  };
+})
