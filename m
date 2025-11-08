From: "Serhii Khoma" <sergey@nordicresults.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] agevault: init at 1.1.1
Date: Sat, 08 Nov 2025 13:38:32 +0000
Message-ID: <459756.patch.8ef90395ab64@nixpkgs.nixlore.dev>
In-Reply-To: <459756@nixpkgs.nixlore.dev>
References: <459756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459756/commits/8ef90395ab6497a682b4440d4d9f28e81d678b85
X-GitHub-Login: srghma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agevault/package.nix | 34 ++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ag/agevault/package.nix

diff --git a/pkgs/by-name/ag/agevault/package.nix b/pkgs/by-name/ag/agevault/package.nix
new file mode 100644
index 000000000000..7cb530efda85
--- /dev/null
+++ b/pkgs/by-name/ag/agevault/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "agevault";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "ndavd";
+    repo = "agevault";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-f7t/hzBfZi3OJtYPM4n5bDhm+LcceinDUZIpVsSSl/s=";
+  };
+
+  vendorHash = "sha256-jiSYg4+RLzezW1D1kWxmNoEn0rlbXRzU3BsK16aP0tw=";
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  meta = {
+    homepage = "https://github.com/ndavd/agevault";
+    changelog = "https://github.com/ndavd/agevault/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ srghma ];
+    mainProgram = "agevault";
+    description = "Directory encryption tool using age file encryption";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+  };
+})
