From: "Inarizxc" <veprevmaksim08@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] disktui: init at 1.2.0
Date: Thu, 04 Dec 2025 22:55:09 +0000
Message-ID: <467941.patch.49ffc74465e7@nixpkgs.nixlore.dev>
In-Reply-To: <467941@nixpkgs.nixlore.dev>
References: <467941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467941/commits/49ffc74465e76f2d9159575f3eb3c8e0947dc55c
X-GitHub-Login: Inarizxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/disktui/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/di/disktui/package.nix

diff --git a/pkgs/by-name/di/disktui/package.nix b/pkgs/by-name/di/disktui/package.nix
new file mode 100644
index 000000000000..07d6322e8557
--- /dev/null
+++ b/pkgs/by-name/di/disktui/package.nix
@@ -0,0 +1,25 @@
+{
+  fetchFromGitHub,
+  rustPlatform,
+  lib,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "disktui";
+  version = "1.2.0";
+  src = fetchFromGitHub {
+    owner = "Maciejonos";
+    repo = "disktui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FDpdOpyvdU2Uw22am/Vkdls+s6ZdmodNt3WAQd8L53I=";
+  };
+  cargoHash = "sha256-CBSd/zeThyhmsaKx8Pg+u14QEQVq5nPLcRKet9n8WC8=";
+
+  meta = {
+    description = "TUI for disk management on Linux";
+    homepage = "https://github.com/Maciejonos/disktui";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Inarizxc ];
+    platforms = lib.platforms.linux;
+    mainProgram = "disktui";
+  };
+})
