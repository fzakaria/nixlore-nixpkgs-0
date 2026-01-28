From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] t-lang: init at 0.3.1
Date: Wed, 28 Jan 2026 04:40:15 +0000
Message-ID: <484620.patch.906cde1a0e9f@nixpkgs.nixlore.dev>
In-Reply-To: <484620@nixpkgs.nixlore.dev>
References: <484620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484620/commits/906cde1a0e9f848da36331f5fd7eb7bc6459cfe1
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/t-/t-lang/package.nix | 34 ++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/t-/t-lang/package.nix

diff --git a/pkgs/by-name/t-/t-lang/package.nix b/pkgs/by-name/t-/t-lang/package.nix
new file mode 100644
index 000000000000..2bc3f98d9a00
--- /dev/null
+++ b/pkgs/by-name/t-/t-lang/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "t-lang";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "alecthomas";
+    repo = "t";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-J/lQ5x72Z6yv/F0+n9tMLsIP4ojrbZKuUajPlvMnBsU=";
+  };
+
+  cargoHash = "sha256-86T8rOKXx6agZw6xu10YVCgP+dyuodCW1ZZlimQFcFk=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Text processing language and utility";
+    longDescription = ''
+      T is a concise language for manipulating text, replacing common usage
+      patterns of Unix utilities like grep, sed, cut, awk, sort, and uniq.
+    '';
+    homepage = "https://github.com/alecthomas/t";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ chillcicada ];
+    mainProgram = "t";
+  };
+})
