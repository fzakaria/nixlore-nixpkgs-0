From: "chansuke" <moonset20@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] lazy-tmux: init at 0.2.1
Date: Mon, 23 Nov 2026 21:24:52 +0000
Message-ID: <592270.patch.fc1a4abad30f@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/fc1a4abad30f3d308dc6aa651e222cd54bfb306a
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazy-tmux/package.nix | 46 +++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/la/lazy-tmux/package.nix

diff --git a/pkgs/by-name/la/lazy-tmux/package.nix b/pkgs/by-name/la/lazy-tmux/package.nix
new file mode 100644
index 000000000000..fd89948056df
--- /dev/null
+++ b/pkgs/by-name/la/lazy-tmux/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "lazy-tmux";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "alchemmist";
+    repo = "lazy-tmux";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-r4XIuYHD7MHkgViaDH6KIJF1rpu5Hj+HrqVF45M1Ojc=";
+  };
+
+  vendorHash = "sha256-wOEt++ZPUJ4fER7o/UiX9kzHaA0iTM3smgqJQdu9aSk=";
+
+  subPackages = [ "cmd/lazy-tmux" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast session manager and saver for tmux";
+    homepage = "https://github.com/alchemmist/lazy-tmux";
+    changelog = "https://github.com/alchemmist/lazy-tmux/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ chansuke ];
+    mainProgram = "lazy-tmux";
+  };
+})
