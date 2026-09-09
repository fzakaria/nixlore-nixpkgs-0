From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccase: init at 0.5.1
Date: Wed, 09 Sep 2026 19:14:25 +0000
Message-ID: <561703.patch.a184f20a6979@nixpkgs.nixlore.dev>
In-Reply-To: <561703@nixpkgs.nixlore.dev>
References: <561703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561703/commits/a184f20a6979f4314ba0cb4d0556fda8420d4bba
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccase/package.nix | 36 +++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/cc/ccase/package.nix

diff --git a/pkgs/by-name/cc/ccase/package.nix b/pkgs/by-name/cc/ccase/package.nix
new file mode 100644
index 000000000000..84968e89e839
--- /dev/null
+++ b/pkgs/by-name/cc/ccase/package.nix
@@ -0,0 +1,36 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ccase";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "stringcase";
+    repo = "ccase";
+    tag = finalAttrs.version;
+    hash = "sha256-VkykOOMHUsJhfktNRfHx+kvB2331PPhT5pW5bX+kLng=";
+  };
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-gi7CR5UUD+qUQ6wx0XepzyHHq9RH7SnsMXIKV4JoiQg=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command line interface to convert strings into any case";
+    homepage = "https://github.com/stringcase/ccase";
+    changelog = "https://github.com/stringcase/ccase/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "ccase";
+    maintainers = with lib.maintainers; [ musjj ];
+  };
+})
