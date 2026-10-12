From: "EdgeLordKirito" <Leiteritz.till@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] depr: init at 0.1.0
Date: Mon, 12 Oct 2026 09:59:41 +0000
Message-ID: <573136.patch.2020d8d60a5c@nixpkgs.nixlore.dev>
In-Reply-To: <573136@nixpkgs.nixlore.dev>
References: <573136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573136/commits/2020d8d60a5cd521671998d82852f882c07ce8eb
X-GitHub-Login: EdgeLordKirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/depr/package.nix | 39 ++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/de/depr/package.nix

diff --git a/pkgs/by-name/de/depr/package.nix b/pkgs/by-name/de/depr/package.nix
new file mode 100644
index 000000000000..d0317ad6f8a0
--- /dev/null
+++ b/pkgs/by-name/de/depr/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromCodeberg,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "depr";
+  version = "0.1.0";
+
+  src = fetchFromCodeberg {
+    owner = "EdgeLordKirito";
+    repo = "depr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6cnTnnW1XSQMEGf6cfnbgSLAme2j3wLH09z6aTYbh54=";
+  };
+
+  vendorHash = "sha256-GZJa45RH/0KcfJZKoM4yBiKhRa8+B3kxXyhrc7u7qR0=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X codeberg.org/EdgeLordKirito/depr/cmd.version=${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    description = "Toggle a suffix (default .old) on files and directories";
+    homepage = "https://codeberg.org/EdgeLordKirito/depr";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ EdgeLordKirito ];
+    mainProgram = "depr";
+  };
+})
+
