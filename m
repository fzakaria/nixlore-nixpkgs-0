From: "EdgeLordKirito" <Leiteritz.till@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] depr: init at 0.1.0
Date: Mon, 12 Oct 2026 10:13:23 +0000
Message-ID: <573141.patch.c7816e99e28e@nixpkgs.nixlore.dev>
In-Reply-To: <573141@nixpkgs.nixlore.dev>
References: <573141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573141/commits/c7816e99e28ee25b8e69080d0a71be3e065a090a
X-GitHub-Login: EdgeLordKirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/depr/package.nix | 38 ++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/de/depr/package.nix

diff --git a/pkgs/by-name/de/depr/package.nix b/pkgs/by-name/de/depr/package.nix
new file mode 100644
index 000000000000..785e70f4bc9f
--- /dev/null
+++ b/pkgs/by-name/de/depr/package.nix
@@ -0,0 +1,38 @@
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
+  __structuredAttrs = true;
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
+    "-X codeberg.org/EdgeLordKirito/depr/cmd.version=${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Toggle a suffix (default .old) on files and directories";
+    homepage = "https://codeberg.org/EdgeLordKirito/depr";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ EdgeLordKirito ];
+    mainProgram = "depr";
+  };
+})
