From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xapp-symbolic-icons: init at 1.0.1
Date: Thu, 13 Nov 2025 01:01:07 +0000
Message-ID: <461099.patch.8f266606a458@nixpkgs.nixlore.dev>
In-Reply-To: <461099@nixpkgs.nixlore.dev>
References: <461099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461099/commits/8f266606a458f30cb09ac4fed3f97a954301323f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/xapp-project/xapp-symbolic-icons/commits/1.0.1
---
 .../x11/desktop-managers/cinnamon.nix         |  1 +
 .../xa/xapp-symbolic-icons/package.nix        | 37 +++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/xa/xapp-symbolic-icons/package.nix

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index ddb9b00c3e49..e10cf1f47c3e 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -211,6 +211,7 @@ in
             mint-x-icons
             mint-y-icons
             xapp # provides some xapp-* icons
+            xapp-symbolic-icons
           ] config.environment.cinnamon.excludePackages
         );
 
diff --git a/pkgs/by-name/xa/xapp-symbolic-icons/package.nix b/pkgs/by-name/xa/xapp-symbolic-icons/package.nix
new file mode 100644
index 000000000000..f37f4125c07c
--- /dev/null
+++ b/pkgs/by-name/xa/xapp-symbolic-icons/package.nix
@@ -0,0 +1,37 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  python3,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "xapp-symbolic-icons";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "xapp-project";
+    repo = "xapp-symbolic-icons";
+    tag = finalAttrs.version;
+    hash = "sha256-TOSbEcxYXuUtc0RC1Seva8uqF5qveVRq2dpG0BZmCK0=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
+  buildInputs = [
+    python3 # xsi-replace-adwaita-symbolic
+  ];
+
+  meta = {
+    homepage = "https://github.com/xapp-project/xapp-symbolic-icons";
+    description = "Set of symbolic icons for GTK applications and projects";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.cinnamon ];
+  };
+})
