From: "boo15mario" <bala.alek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] universal-startup-manager: init at 1.1.1
Date: Fri, 16 Jan 2026 00:48:10 +0000
Message-ID: <480541.patch.0ab38732ce0c@nixpkgs.nixlore.dev>
In-Reply-To: <480541@nixpkgs.nixlore.dev>
References: <480541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480541/commits/0ab38732ce0cc237b06774ce64c8c4acff3aa071
X-GitHub-Login: Boo15mario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../un/universal-startup-manager/package.nix  | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/un/universal-startup-manager/package.nix

diff --git a/pkgs/by-name/un/universal-startup-manager/package.nix b/pkgs/by-name/un/universal-startup-manager/package.nix
new file mode 100644
index 000000000000..9828ecf05493
--- /dev/null
+++ b/pkgs/by-name/un/universal-startup-manager/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wrapGAppsHook4,
+  gtk4,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "universal-startup-manager";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "boo15mario";
+    repo = "universal-startup-manager";
+    rev = "v${version}";
+    hash = "sha256-PpwrEoWwrUu/rMUzbXFmIOrPWW9wGH7H2fgL9tVJZhY=";
+  };
+
+  cargoHash = "sha256-+BW4hrSn6WECdaklCx+KQLn/hu2vhkSfrXq2+2QK+hk=";
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+  ];
+
+  meta = {
+    description = "Manage startup applications across different environments";
+    homepage = "https://github.com/boo15mario/universal-startup-manager";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "universal-startup-manager";
+    platforms = lib.platforms.linux;
+  };
+}
