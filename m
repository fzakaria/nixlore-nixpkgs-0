From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] titus: init at 1.2.9
Date: Mon, 21 Sep 2026 14:35:54 +0000
Message-ID: <565565.patch.ad78e5dbb452@nixpkgs.nixlore.dev>
In-Reply-To: <565565@nixpkgs.nixlore.dev>
References: <565565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565565/commits/ad78e5dbb452b893ec2c51c4b89e011631f0540a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to scan for secrets

https://github.com/praetorian-inc/titus
---
 pkgs/by-name/ti/titus/package.nix | 57 +++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ti/titus/package.nix

diff --git a/pkgs/by-name/ti/titus/package.nix b/pkgs/by-name/ti/titus/package.nix
new file mode 100644
index 000000000000..caa917ff7cfb
--- /dev/null
+++ b/pkgs/by-name/ti/titus/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  gitMinimal,
+  makeWrapper,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "titus";
+  version = "1.2.9";
+
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "praetorian-inc";
+    repo = "titus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Z8flufvaUI+eA9PpYJihE3afZX1ZmvcnV9LORWVeNHc=";
+  };
+
+  vendorHash = "sha256-1kJeOd9laPbGBQP4hDKg5t4rVy0NqUG4QZj9LupV7+c=";
+
+  ldflags = [
+    "-s"
+    "-X=main.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [
+    gitMinimal
+    makeWrapper
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = "version";
+
+  postFixup = ''
+    wrapProgram $out/bin/titus --prefix PATH : ${lib.makeBinPath [ gitMinimal ]}
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool to scan for secrets";
+    homepage = "https://github.com/praetorian-inc/titus";
+    changelog = "https://github.com/praetorian-inc/titus/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "titus";
+  };
+})
