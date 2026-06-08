From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leetsolve: init at 1.2.0
Date: Mon, 08 Jun 2026 21:01:21 +0000
Message-ID: <529659.patch.96ddb72fc7fc@nixpkgs.nixlore.dev>
In-Reply-To: <529659@nixpkgs.nixlore.dev>
References: <529659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529659/commits/96ddb72fc7fc6c2190e7d85030bba10a1647d879
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homepage: https://github.com/eannchen/leetsolv

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/le/leetsolv/package.nix | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/le/leetsolv/package.nix

diff --git a/pkgs/by-name/le/leetsolv/package.nix b/pkgs/by-name/le/leetsolv/package.nix
new file mode 100644
index 000000000000..1efc4fb78c8c
--- /dev/null
+++ b/pkgs/by-name/le/leetsolv/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "leetsolv";
+  version = "1.2.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "eannchen";
+    repo = "leetsolv";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZZ5TtrVUVWUTrGkp4p5k/aNT/XfCwJPsTjTUMcSz7sc=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-X main.Version=${finalAttrs.version}"
+    "-X main.BuildTime=1970-01-01T00:00:00Z"
+    "-X main.GitCommit=${finalAttrs.src.rev}"
+  ];
+
+  # needed for unit tests, also for version test
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Spaced repetition CLI for DSA and LeetCode";
+    homepage = "https://github.com/eannchen/leetsolv";
+    changelog = "https://github.com/eannchen/leetsolv/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    mainProgram = "leetsolv";
+  };
+})
