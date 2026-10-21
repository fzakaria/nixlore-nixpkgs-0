From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mayberry: init at 0.8.29
Date: Wed, 21 Oct 2026 21:52:38 +0000
Message-ID: <577043.patch.494ecce8f702@nixpkgs.nixlore.dev>
In-Reply-To: <577043@nixpkgs.nixlore.dev>
References: <577043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577043/commits/494ecce8f702979c5ddcef0a7911f14bd4d194b3
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/by-name/ma/mayberry/package.nix | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ma/mayberry/package.nix

diff --git a/pkgs/by-name/ma/mayberry/package.nix b/pkgs/by-name/ma/mayberry/package.nix
new file mode 100644
index 000000000000..002fcfd8307f
--- /dev/null
+++ b/pkgs/by-name/ma/mayberry/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mayberry";
+  version = "0.8.29";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "SoFriendly";
+    repo = "mayberry-branch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-utXzQVsrsBVy0gVbPPZASpIuH7VVfTQP8JzO//GnIqQ=";
+  };
+
+  vendorHash = "sha256-oe5njWVW7EEvxTY+HlNGqXr4ZYQ8KZDP4H3dzItUE3s=";
+
+  subPackages = [ "cmd/branch" ];
+
+  # tests spin up httptest servers
+  __darwinAllowLocalNetworking = true;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/branch $out/bin/mayberry
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Federated library branch daemon for Mayberry";
+    homepage = "https://joinmayberry.com/";
+    changelog = "https://github.com/SoFriendly/mayberry-branch/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ arunoruto ];
+    mainProgram = "mayberry";
+  };
+})
