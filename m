From: "drew" <me@andrinoff.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matcha: init at 0.37.0
Date: Mon, 11 May 2026 09:30:41 +0000
Message-ID: <518988.patch.845ea87f82a6@nixpkgs.nixlore.dev>
In-Reply-To: <518988@nixpkgs.nixlore.dev>
References: <518988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518988/commits/845ea87f82a687c71cb462524aed183044e09041
X-GitHub-Login: andrinoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: drew <me@andrinoff.com>
---
 pkgs/by-name/ma/matcha/package.nix | 63 ++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ma/matcha/package.nix

diff --git a/pkgs/by-name/ma/matcha/package.nix b/pkgs/by-name/ma/matcha/package.nix
new file mode 100644
index 000000000000..061b117603d4
--- /dev/null
+++ b/pkgs/by-name/ma/matcha/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  pkg-config,
+  pcsclite,
+  stdenv,
+  apple-sdk_15,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "matcha";
+  version = "0.37.0";
+
+  src = fetchFromGitHub {
+    owner = "floatpane";
+    repo = "matcha";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bvy7og6om+Mqn4J0GrtIx8VQQXUiy8Y7Kueyfj5FWWQ=";
+  };
+
+  vendorHash = "sha256-SH7zP5+3R82mMx9vHY8QbPUkLr29pwbIbiV55UUQu+M=";
+  proxyVendor = true;
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    pkg-config
+  ];
+
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [ pcsclite ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
+
+  subPackages = [ "." ];
+
+  env.CGO_ENABLED = 1;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+    "-X main.date=1970-01-01T00:00:00Z"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Beautiful and functional email client for the terminal";
+    homepage = "https://matcha.email";
+    changelog = "https://github.com/floatpane/matcha/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "matcha";
+    maintainers = with lib.maintainers; [ andrinoff ];
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+  };
+})
