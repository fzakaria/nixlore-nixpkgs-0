From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] toml-test: init at 1.6.0
Date: Wed, 05 Nov 2025 02:26:50 +0000
Message-ID: <458692.patch.e110e409abbb@nixpkgs.nixlore.dev>
In-Reply-To: <458692@nixpkgs.nixlore.dev>
References: <458692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458692/commits/e110e409abbba6ff7dd76ed0115fb91fd42789a6
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toml-test/package.nix | 45 +++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/to/toml-test/package.nix

diff --git a/pkgs/by-name/to/toml-test/package.nix b/pkgs/by-name/to/toml-test/package.nix
new file mode 100644
index 000000000000..14cbd6b129fe
--- /dev/null
+++ b/pkgs/by-name/to/toml-test/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "toml-test";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "toml-lang";
+    repo = "toml-test";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jOFkSEDNvvx8svgyYYpAbveQsclMsQRKJ2ocA6ty1Kw=";
+  };
+
+  vendorHash = "sha256-yt5rwpYzO38wEUhcyG4G367Byek20Uz3u+buAazq/5A=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X zgo.at/zli.version=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Language agnostic test suite for TOML parsers";
+    homepage = "https://github.com/toml-lang/toml-test";
+    changelog = "https://github.com/toml-lang/toml-test/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      yzx9
+      defelo
+    ];
+    mainProgram = "toml-test";
+  };
+})
