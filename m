From: "Vinny Meller" <vinnymeller@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxai: init at 1.1.1
Date: Fri, 19 Sep 2025 01:06:14 +0000
Message-ID: <444178.patch.ef4adebc71f6@nixpkgs.nixlore.dev>
In-Reply-To: <444178@nixpkgs.nixlore.dev>
References: <444178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444178/commits/ef4adebc71f6ac1af296f06a8eede7042c900303
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmuxai/package.nix | 51 ++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/tm/tmuxai/package.nix

diff --git a/pkgs/by-name/tm/tmuxai/package.nix b/pkgs/by-name/tm/tmuxai/package.nix
new file mode 100644
index 000000000000..a9ccbc8dfaaf
--- /dev/null
+++ b/pkgs/by-name/tm/tmuxai/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "tmuxai";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "alvinunreal";
+    repo = "tmuxai";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-L3PFyNkvEHfZ2pZFaurFKwHjhdZ+YBXtN2QuKFvktP4=";
+  };
+
+  vendorHash = "sha256-Ev3COZBVCACzCDbdKddJE67qMMzClZB9NHGNHHHaK7E=";
+
+  ldflags = [
+    "-s"
+    "-X=github.com/alvinunreal/tmuxai/internal.Version=v${finalAttrs.version}"
+    "-X=github.com/alvinunreal/tmuxai/internal.Commit=${finalAttrs.src.rev}"
+    "-X=github.com/alvinunreal/tmuxai/internal.Date=1970-01-01T00:00:00Z"
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  versionCheckKeepEnvironment = [ "HOME" ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  __darwinAllowLocalNetworking = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "AI-Powered, Non-Intrusive Terminal Assistant";
+    homepage = "https://github.com/alvinunreal/tmuxai";
+    changelog = "https://github.com/alvinunreal/tmuxai/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ vinnymeller ];
+    mainProgram = "tmuxai";
+  };
+})
