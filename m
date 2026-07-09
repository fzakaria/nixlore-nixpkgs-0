From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bbrew: init at 2.3.1
Date: Thu, 09 Jul 2026 11:50:52 +0000
Message-ID: <539962.patch.4bd348992f2a@nixpkgs.nixlore.dev>
In-Reply-To: <539962@nixpkgs.nixlore.dev>
References: <539962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539962/commits/4bd348992f2aee17552c27245db9aee7cdc3fb48
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Bold Brew, a TUI for managing Homebrew, Flatpak, and Mac App Store packages.

Homepage: https://bold-brew.com

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/bb/bbrew/package.nix | 45 +++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/bb/bbrew/package.nix

diff --git a/pkgs/by-name/bb/bbrew/package.nix b/pkgs/by-name/bb/bbrew/package.nix
new file mode 100644
index 000000000000..6c0ed0daf9d2
--- /dev/null
+++ b/pkgs/by-name/bb/bbrew/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "bbrew";
+  version = "2.3.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Valkyrie00";
+    repo = "bold-brew";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-g74rBvBlw/rlLmZdJtIeIp0sba0Q6kFyhlHTwegOA+0=";
+  };
+
+  vendorHash = "sha256-5gFyfyerRKfq0uGkyIJ1W4XLhyRR5qPyhc/f2Y2skrI=";
+
+  subPackages = [ "cmd/bbrew" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X bbrew/internal/services.AppVersion=${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TUI for managing Homebrew, Flatpak, and Mac App Store packages";
+    homepage = "https://bold-brew.com";
+    changelog = "https://github.com/Valkyrie00/bold-brew/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tyceherrman ];
+    platforms = lib.platforms.unix;
+    mainProgram = "bbrew";
+  };
+})
