From: "hustlerone" <nine-ball@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] infrarust: init at 1.6.3
Date: Wed, 18 Mar 2026 13:45:16 +0000
Message-ID: <501025.patch.16804ddb58ef@nixpkgs.nixlore.dev>
In-Reply-To: <501025@nixpkgs.nixlore.dev>
References: <501025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501025/commits/16804ddb58ef98c99af39c556cabc87d8447fea1
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/infrarust/package.nix | 28 +++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/in/infrarust/package.nix

diff --git a/pkgs/by-name/in/infrarust/package.nix b/pkgs/by-name/in/infrarust/package.nix
new file mode 100644
index 000000000000..743e66fcf7fa
--- /dev/null
+++ b/pkgs/by-name/in/infrarust/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "infrarust";
+  version = "1.6.3";
+
+  src = fetchFromGitHub {
+    owner = "Shadowner";
+    repo = "Infrarust";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ntHWteA1UDpXJc7HfRAmLN3lLz2Tn+u6n53vJDv7IRQ=";
+  };
+
+  cargoHash = "sha256-a210tGEkDpleXrjtGv9YU/z/2K5Q9Tj80aMfUK4fbdA=";
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "High-Performance Minecraft Reverse Proxy in Rust";
+    homepage = "https://github.com/shadowner/infrarust";
+    changelog = "https://github.com/Shadowner/Infrarust/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ hustlerone ];
+  };
+})
