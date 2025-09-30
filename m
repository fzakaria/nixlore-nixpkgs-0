From: "Peter Hansson" <peter.hansson17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tfctl: init at 0.16.5
Date: Tue, 30 Sep 2025 17:57:05 +0000
Message-ID: <447549.patch.483f6dc0d811@nixpkgs.nixlore.dev>
In-Reply-To: <447549@nixpkgs.nixlore.dev>
References: <447549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447549/commits/483f6dc0d811f387e2850ffc212f973d04e4fcc8
X-GitHub-Login: Lunkentuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tfctl/package.nix | 57 +++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/tf/tfctl/package.nix

diff --git a/pkgs/by-name/tf/tfctl/package.nix b/pkgs/by-name/tf/tfctl/package.nix
new file mode 100644
index 000000000000..245d2b93954a
--- /dev/null
+++ b/pkgs/by-name/tf/tfctl/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  makeWrapper,
+  kubectl,
+}:
+buildGoModule (finalAttrs: {
+  pname = "tfctl";
+  version = "0.16.5";
+  src = fetchFromGitHub {
+    owner = "flux-iac";
+    repo = "tofu-controller";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-I2gWdTJHmPXvuqomsoD2ufWdPGG95+8NNf6DOVw/W9c=";
+  };
+  vendorHash = "sha256-6gwkIbvddIwKwvq7y6Oj90oMTeKgI0jDghLSQ1cVEe0=";
+
+  subPackages = [ "cmd/tfctl" ];
+  ldflags = [
+    "-X main.BuildSHA=${finalAttrs.src.tag}"
+    "-X main.BuildVersion=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+
+  # Wrap with kubectl since tfctl/break_glass.go executes kubectl
+  postInstall = ''
+    wrapProgram $out/bin/tfctl \
+      --prefix PATH : ${lib.makeBinPath [ kubectl ]}
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    for shell in bash zsh fish ; do
+      $out/bin/tfctl completion "$shell" > "tfctl.$shell"
+    done
+
+    installShellCompletion tfctl.{bash,zsh,fish}
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://github.com/flux-iac/tofu-controller";
+    description = "Cli for managing tofu-controller";
+    mainProgram = "tfctl";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      lunkentuss
+    ];
+  };
+})
