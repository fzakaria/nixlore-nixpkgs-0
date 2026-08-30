From: "ErmitaVulpe" <tymon.wilczek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] surge-downloader: init at 0.12.1
Date: Sun, 30 Aug 2026 06:40:10 +0000
Message-ID: <557918.patch.19b6ff200354@nixpkgs.nixlore.dev>
In-Reply-To: <557918@nixpkgs.nixlore.dev>
References: <557918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557918/commits/19b6ff200354735d87b270a53235631a4fdd5a30
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 02353e176cab9a64aa76d4192c83e77a7bed9e7a)
---
 pkgs/by-name/su/surge-downloader/package.nix | 63 ++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/su/surge-downloader/package.nix

diff --git a/pkgs/by-name/su/surge-downloader/package.nix b/pkgs/by-name/su/surge-downloader/package.nix
new file mode 100644
index 000000000000..d67ee52f40d4
--- /dev/null
+++ b/pkgs/by-name/su/surge-downloader/package.nix
@@ -0,0 +1,63 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  stdenv,
+  versionCheckHook,
+}:
+buildGoModule (finalAttrs: {
+  pname = "surge-downloader";
+  version = "0.12.1";
+
+  src = fetchFromGitHub {
+    owner = "SurgeDM";
+    repo = "Surge";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cUJwt4gRdlQvMnrEvYG7JZe/2oz4cN9k35TEur13Sks=";
+  };
+
+  vendorHash = "sha256-Ei2i7dQ9s42Gg6f2iLABbTG7OQspjHoRnqIhkfcNvFo=";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-X github.com/SurgeDM/Surge/cmd.Version=${finalAttrs.version}"
+  ];
+
+  postInstall =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        mv $out/bin/Surge $out/bin/surge.tmp
+        mv $out/bin/surge.tmp $out/bin/surge
+      ''
+    else
+      ''
+        mv $out/bin/Surge $out/bin/surge
+        ln -s $out/bin/surge $out/bin/Surge
+      '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "TUI download manager";
+    longDescription = ''
+      Surge is a blazing fast, open-source terminal (TUI) download manager built in Go.
+      Designed for power users who prefer a keyboard-driven workflow. It features a beautiful TUI,
+      as well as a background Headless Server and a CLI tool for automation.
+    '';
+    homepage = "https://github.com/SurgeDM/Surge";
+    changelog = "https://github.com/SurgeDM/Surge/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    mainProgram = "surge";
+    maintainers = with lib.maintainers; [ ErmitaVulpe ];
+  };
+})
