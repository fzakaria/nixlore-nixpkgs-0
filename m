From: "nixtrim" <omuaz01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cclip: init at 3.3.1
Date: Wed, 11 Mar 2026 14:26:56 +0000
Message-ID: <498889.patch.8cc4961b4b38@nixpkgs.nixlore.dev>
In-Reply-To: <498889@nixpkgs.nixlore.dev>
References: <498889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498889/commits/8cc4961b4b383a1b7123973147a6c5b6a432199b
X-GitHub-Login: rootrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply suggestions from code review

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/cc/cclip/package.nix | 49 +++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/cc/cclip/package.nix

diff --git a/pkgs/by-name/cc/cclip/package.nix b/pkgs/by-name/cc/cclip/package.nix
new file mode 100644
index 000000000000..049bcce789c4
--- /dev/null
+++ b/pkgs/by-name/cc/cclip/package.nix
@@ -0,0 +1,49 @@
+{
+  stdenv,
+  lib,
+  meson,
+  ninja,
+  wayland,
+  wayland-scanner,
+  pkg-config,
+  fetchFromGitHub,
+  gitMinimal,
+  xxHash,
+  sqlite,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cclip";
+  version = "3.3.1";
+
+  src = fetchFromGitHub {
+    owner = "heather7283";
+    repo = "cclip";
+    tag = finalAttrs.version;
+    hash = "sha256-rjDCYag0aG9mZuwzWNS5z/CzeEtpdjc9iMypKqIZK60=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+    gitMinimal
+  ];
+
+  buildInputs = [
+    wayland
+    sqlite
+    xxHash
+  ];
+
+  meta = {
+    description = "clipboard manager for wayland";
+    homepage = "https://github.com/heather7283/cclip";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    mainProgram = "cclip";
+    maintainers = with lib.maintainers; [ rootrim ];
+  };
+})
