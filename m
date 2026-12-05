From: "Jonathan Zeppettini" <jz@jz.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gflex: init at 0.4.1
Date: Sat, 05 Dec 2026 09:20:31 +0000
Message-ID: <597861.patch.b4fd1f1151e6@nixpkgs.nixlore.dev>
In-Reply-To: <597861@nixpkgs.nixlore.dev>
References: <597861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597861/commits/b4fd1f1151e63320904403e9b2a76b9741313f7d
X-GitHub-Login: jzbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gflex/package.nix | 59 +++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/gf/gflex/package.nix

diff --git a/pkgs/by-name/gf/gflex/package.nix b/pkgs/by-name/gf/gflex/package.nix
new file mode 100644
index 000000000000..37314d01a790
--- /dev/null
+++ b/pkgs/by-name/gf/gflex/package.nix
@@ -0,0 +1,59 @@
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
+  pname = "gflex";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "jzbz";
+    repo = "gflex";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+MR5IF9wT3XZKJ1Y6mTfOW7ogd6vi/1WcuCgeqxF95o=";
+  };
+
+  vendorHash = "sha256-P6866QziKScrTC48pxLKr2cS57t0dHzonDVOQDM7DNo=";
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/jzbz/gflex/internal/cli.Version=v${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    install -Dm644 packaging/udev/70-gflex.rules $out/lib/udev/rules.d/70-gflex.rules
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd gflex \
+      --bash <($out/bin/gflex completion bash) \
+      --fish <($out/bin/gflex completion fish) \
+      --zsh <($out/bin/gflex completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Program Werewolf VFLEX USB-C PD adapters over USB-MIDI";
+    homepage = "https://github.com/jzbz/gflex";
+    changelog = "https://github.com/jzbz/gflex/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jzbz ];
+    mainProgram = "gflex";
+    platforms = lib.platforms.linux;
+  };
+})
