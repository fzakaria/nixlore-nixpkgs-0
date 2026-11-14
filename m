From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fenrir: init at 0.1.0
Date: Sat, 14 Nov 2026 16:52:32 +0000
Message-ID: <588269.patch.4d9c201b2035@nixpkgs.nixlore.dev>
In-Reply-To: <588269@nixpkgs.nixlore.dev>
References: <588269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588269/commits/4d9c201b203571d16fe2629d813f64419210f743
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool for WordPress attack surface mapping, plugin fingerprinting,
and offline CVE correlation

https://github.com/cyeezy08/fenrirlvx
---
 pkgs/by-name/fe/fenrir/package.nix | 49 ++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/fe/fenrir/package.nix

diff --git a/pkgs/by-name/fe/fenrir/package.nix b/pkgs/by-name/fe/fenrir/package.nix
new file mode 100644
index 000000000000..b21ade36a517
--- /dev/null
+++ b/pkgs/by-name/fe/fenrir/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "fenrir";
+  version = "0.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cyeezy08";
+    repo = "fenrirlvx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vwwNKt8GsX2+Ik9G7dungXNYIZ2LZZ/J+Qt/0yVvxvo=";
+  };
+
+  vendorHash = "sha256-2rA0Z33J8R5KMZ/NQ25Eww0NUia8oDZvOCGqgqQthkQ=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  ldflags = [
+    "-s"
+    "-X=github.com/leviathan-offsec/FenrirLVX/cmd.Version=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/FenrirLVX $out/bin/$pname
+  '';
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = [ "version" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for WordPress attack surface mapping, plugin fingerprinting, and offline CVE correlation";
+    homepage = "https://github.com/cyeezy08/fenrirlvx";
+    changelog = "https://github.com/cyeezy08/fenrirlvx/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "fenrir";
+  };
+})
