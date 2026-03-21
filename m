From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asccli: init at 1.0.1
Date: Sat, 21 Mar 2026 00:08:07 +0000
Message-ID: <501799.patch.cfe98c9d4cfc@nixpkgs.nixlore.dev>
In-Reply-To: <501799@nixpkgs.nixlore.dev>
References: <501799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501799/commits/cfe98c9d4cfc009dd8511a2ad60741ca71686616
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asccli/package.nix | 66 ++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/as/asccli/package.nix

diff --git a/pkgs/by-name/as/asccli/package.nix b/pkgs/by-name/as/asccli/package.nix
new file mode 100644
index 000000000000..140602c968e9
--- /dev/null
+++ b/pkgs/by-name/as/asccli/package.nix
@@ -0,0 +1,66 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  git,
+  lib,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "asccli";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "rudrankriyam";
+    repo = "App-Store-Connect-CLI";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-e2USts+HC3skFvexeKhKSJT0KxHlB5LFr54lqGjhZqM=";
+  };
+
+  vendorHash = "sha256-712Q7KiFQyTDjX4Srhukv3eQ84MRjnQxrpgBfqK2xa4=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+    "-X main.commit=${finalAttrs.src.rev}"
+    "-X main.date=1970-01-01T00:00:00Z"
+  ];
+
+  postInstall = ''
+    mv $out/bin/App-Store-Connect-CLI $out/bin/asc
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  __darwinAllowLocalNetworking = true;
+  nativeCheckInputs = [ git ];
+  preCheck = ''
+    export ASC_BYPASS_KEYCHAIN=1
+  '';
+  checkFlags =
+    let
+      skippedTests = [
+        "TestDefaultRunSkillsCheckCommand_UsesSkillsBinaryCheckCommand"
+        "TestDefaultRunSkillsCheckCommand_FallsBackToNpxOffline"
+        "TestDefaultRunSkillsCheckCommand_OfflineCacheMissIsUnavailable"
+        "TestAuthLogoutCommand"
+        "TestAuthStatusInvalidBypassWarningPrintedOnce"
+      ];
+    in
+    [
+      "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$"
+    ];
+
+  meta = {
+    description = "Scriptable CLI for the App Store Connect API";
+    homepage = "https://asccli.sh";
+    changelog = "https://github.com/rudrankriyam/App-Store-Connect-CLI/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      DimitarNestorov
+    ];
+    mainProgram = "asc";
+  };
+})
