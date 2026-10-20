From: "M. Ian Graham" <games@miangraham.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miri: init at 0.1.3
Date: Tue, 20 Oct 2026 23:51:31 +0000
Message-ID: <576598.patch.7bf04b209a71@nixpkgs.nixlore.dev>
In-Reply-To: <576598@nixpkgs.nixlore.dev>
References: <576598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576598/commits/7bf04b209a7120b3b41c759fd62e5ca03d8bb13c
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miri/package.nix | 33 ++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/mi/miri/package.nix

diff --git a/pkgs/by-name/mi/miri/package.nix b/pkgs/by-name/mi/miri/package.nix
new file mode 100644
index 000000000000..887d19c742e3
--- /dev/null
+++ b/pkgs/by-name/mi/miri/package.nix
@@ -0,0 +1,33 @@
+{
+  pkgs,
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "miri";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "MintyDoggo";
+    repo = "miri";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nxPMvUyV2vSTANLJdQ4kagqulZaLKmbJjAINPMbeNc4=";
+  };
+
+  cargoHash = "sha256-3qRY9Wm/eQFGhVPdOigB0qmI7qG4FZx3/gbOLGPmvz4=";
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Niri extension adding optional tiling layouts such as Master Stack";
+    homepage = "https://github.com/MintyDoggo/miri";
+    changelog = "https://github.com/MintyDoggo/miri/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      miangraham
+    ];
+    mainProgram = "miri";
+    platforms = lib.platforms.linux;
+  };
+})
