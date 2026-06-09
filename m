From: "Meow" <github@xela.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] colloid-cursors: init at 2025-07-19
Date: Tue, 09 Jun 2026 21:05:22 +0000
Message-ID: <530080.patch.684b560188f1@nixpkgs.nixlore.dev>
In-Reply-To: <530080@nixpkgs.nixlore.dev>
References: <530080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530080/commits/684b560188f12843099445c735b942d3c8268aac
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 819c818085af709f9607aea1999044c4d9f8e75d)
---
 pkgs/by-name/co/colloid-cursors/package.nix | 39 +++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/co/colloid-cursors/package.nix

diff --git a/pkgs/by-name/co/colloid-cursors/package.nix b/pkgs/by-name/co/colloid-cursors/package.nix
new file mode 100644
index 000000000000..2939b6a03ce6
--- /dev/null
+++ b/pkgs/by-name/co/colloid-cursors/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  gitUpdater,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "colloid-cursors";
+  version = "2025-07-19";
+
+  src = fetchFromGitHub {
+    owner = "vinceliuice";
+    repo = "Colloid-icon-theme";
+    tag = finalAttrs.version;
+    hash = "sha256-x2SSaIkKm1415avO7R6TPkpghM30HmMdjMFUUyPWZsk=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    # Loosely based on the install script: https://github.com/vinceliuice/Colloid-icon-theme/blob/main/cursors/install.sh
+    mkdir -p $out/share/icons
+    cp -r cursors/dist $out/share/icons/Colloid-cursors
+    cp -r cursors/dist-dark $out/share/icons/Colloid-dark-cursors
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Colloid cursor theme";
+    homepage = "https://github.com/vinceliuice/Colloid-icon-theme/tree/main/cursors#readme";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ xelacodes ];
+  };
+})
