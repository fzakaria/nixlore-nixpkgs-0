From: "Matt Field" <matt@mild.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kratix: init at 0.7.0
Date: Sat, 16 Aug 2025 19:54:47 +0000
Message-ID: <434305.patch.b8bf7f13ee5b@nixpkgs.nixlore.dev>
In-Reply-To: <434305@nixpkgs.nixlore.dev>
References: <434305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434305/commits/b8bf7f13ee5b9f24dbb785f82874fdf075457102
X-GitHub-Login: mattfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/kratix/package.nix | 58 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  4 +++
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/kr/kratix/package.nix

diff --git a/pkgs/by-name/kr/kratix/package.nix b/pkgs/by-name/kr/kratix/package.nix
new file mode 100644
index 000000000000..cd56b8b9b91b
--- /dev/null
+++ b/pkgs/by-name/kr/kratix/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+  stdenv,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "kratix-cli";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "syntasso";
+    repo = "kratix-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-n+qlYkci9Megt8SqEyScJnOLyboXxbPHc5KZUw0Fgq8=";
+  };
+
+  vendorHash = "sha256-NrNIGKUSm6mCOlLhI0rRp+GQLZ5p/aFo4/7P2pm64jY=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  subPackages = [ "cmd/kratix" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  env.CGO_ENABLED = 0;
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    for shell in bash fish zsh; do
+      installShellCompletion --cmd kratix \
+        --$shell <($out/bin/kratix completion $shell)
+    done
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI-based tool to build Promises";
+    homepage = "https://github.com/syntasso/kratix-cli";
+    changelog = "https://github.com/syntasso/kratix-cli/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      mattfield
+    ];
+    mainProgram = "kratix";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be7f042314fa..eec2c9048bc7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16212,4 +16212,8 @@ with pkgs;
   davis = callPackage ../by-name/da/davis/package.nix {
     php = php83; # https://github.com/tchapi/davis/issues/195
   };
+
+  kratix = callPackage ../by-name/kr/kratix/package.nix {
+    buildGoModule = buildGo125Module;
+  };
 }
