From: =?utf-8?q?Kristoffer_Plagborg_Bak_S=C3=B8rensen?= <kristoffer.plagborgbak.soerensen@beumer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockpin: init at 0.3.0
Date: Fri, 01 May 2026 13:37:25 +0000
Message-ID: <515481.patch.8fc9d270269a@nixpkgs.nixlore.dev>
In-Reply-To: <515481@nixpkgs.nixlore.dev>
References: <515481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515481/commits/8fc9d270269af452d09d034b37144c4692892b29
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dockpin/package.nix | 54 +++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/do/dockpin/package.nix

diff --git a/pkgs/by-name/do/dockpin/package.nix b/pkgs/by-name/do/dockpin/package.nix
new file mode 100644
index 000000000000..7def28221344
--- /dev/null
+++ b/pkgs/by-name/do/dockpin/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "dockpin";
+  version = "0.3.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Jille";
+    repo = "dockpin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6KwVypt9PGI6508XOCbhNtpTVOBi2kdhLlyxxjkzi9Q=";
+  };
+
+  vendorHash = "sha256-HdZO/o49Gbu0M+W2U/265slzvVFTl1iu+m6BKMe/CcQ=";
+
+  ldflags = [ "-s" ];
+
+  postPatch = ''
+    substituteInPlace main.go \
+      --replace-fail 'Version: "dev"' 'Version: "${finalAttrs.version}"'
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd dockpin \
+      --bash <($out/bin/dockpin completion bash) \
+      --fish <($out/bin/dockpin completion fish) \
+      --zsh <($out/bin/dockpin completion zsh)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool for pinning Docker image and apt package versions";
+    homepage = "https://github.com/Jille/dockpin";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "dockpin";
+  };
+})
