From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] niri-sidebar: init at 0.4.0
Date: Wed, 26 Aug 2026 00:10:00 +0000
Message-ID: <556573.patch.be7136282d3d@nixpkgs.nixlore.dev>
In-Reply-To: <556573@nixpkgs.nixlore.dev>
References: <556573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556573/commits/be7136282d3dab31e3192dde0478d62b6fa8dbc7
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niri-sidebar/package.nix | 29 ++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ni/niri-sidebar/package.nix

diff --git a/pkgs/by-name/ni/niri-sidebar/package.nix b/pkgs/by-name/ni/niri-sidebar/package.nix
new file mode 100644
index 000000000000..014e01cef36c
--- /dev/null
+++ b/pkgs/by-name/ni/niri-sidebar/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "niri-sidebar";
+  version = "0.4.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Vigintillionn";
+    repo = "niri-sidebar";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MYP1ZiwV9+yJhl0zpuri6NQkQHlaYZjGBhXpZEaPZyI=";
+  };
+
+  cargoHash = "sha256-zZlfwAxWE1ZZy6k7QoBOamCGigGShd89sD27vfvgR00=";
+
+  meta = {
+    description = "Lightweight, external sidebar manager for the Niri window manager";
+    homepage = "https://github.com/Vigintillionn/niri-sidebar";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fin444 ];
+    mainProgram = "niri-sidebar";
+    platforms = lib.platforms.linux;
+  };
+})
