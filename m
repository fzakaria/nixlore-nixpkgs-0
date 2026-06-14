From: "Timofey Katkov" <kat.ok.timofey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osmedeus: init at 5.0.3
Date: Sun, 14 Jun 2026 13:58:49 +0000
Message-ID: <531663.patch.c1fd35342b6b@nixpkgs.nixlore.dev>
In-Reply-To: <531663@nixpkgs.nixlore.dev>
References: <531663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531663/commits/c1fd35342b6b6eb9e4381f6cdba9c2645e8cb368
X-GitHub-Login: Hi-Timofey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osmedeus/package.nix | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/os/osmedeus/package.nix

diff --git a/pkgs/by-name/os/osmedeus/package.nix b/pkgs/by-name/os/osmedeus/package.nix
new file mode 100644
index 000000000000..eb9199ffc1ed
--- /dev/null
+++ b/pkgs/by-name/os/osmedeus/package.nix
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
+  pname = "osmedeus";
+  version = "5.0.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "j3ssie";
+    repo = "osmedeus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KsYbPOPP2LCOmZOGZLzuDJtg3UR0Kn9Lkyp1KbsoOjg=";
+  };
+
+  vendorHash = "sha256-sIf54V4jhTOztpTc1y5emMsOB7TNzCvQxByF+iNQF2g=";
+
+  subPackages = [ "cmd/osmedeus" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.CommitHash=${finalAttrs.src.rev}"
+  ];
+
+  # Requires additional setup
+  doCheck = false;
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modern Orchestration Engine for Security";
+    longDescription = ''
+      Osmedeus is a security focused declarative orchestration engine that simplifies complex workflow automation into auditable YAML definitions, complete with encrypted data handling, secure credential management, and sandboxed execution.
+    '';
+    homepage = "https://github.com/j3ssie/osmedeus";
+    changelog = "https://github.com/j3ssie/osmedeus/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ katok ];
+    mainProgram = "osmedeus";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
