From: "Julian Pinzer" <julian@jpinzer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] home-assistant-themes.material-you-theme: init at 5.0.1
Date: Sun, 10 May 2026 18:28:55 +0000
Message-ID: <518790.patch.cbd8fa59860e@nixpkgs.nixlore.dev>
In-Reply-To: <518790@nixpkgs.nixlore.dev>
References: <518790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518790/commits/cbd8fa59860e51a6833c81686dd746f809a3a8e8
X-GitHub-Login: Ansh-Sonkusare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../themes/material-you-theme/package.nix     | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  7 ++++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/themes/material-you-theme/package.nix

diff --git a/pkgs/servers/home-assistant/themes/material-you-theme/package.nix b/pkgs/servers/home-assistant/themes/material-you-theme/package.nix
new file mode 100644
index 000000000000..0d9fe767c0e8
--- /dev/null
+++ b/pkgs/servers/home-assistant/themes/material-you-theme/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "material-you-theme";
+  version = "5.0.1";
+
+  src = fetchFromGitHub {
+    owner = "Nerwyn";
+    repo = "material-you-theme";
+    tag = version;
+    hash = "sha256-xJXhvKwp/l08/ZWi3OcGPmCdsUiMjBDwrKz5OIpD2t8=";
+  };
+
+  npmDepsHash = "sha256-g133Je2Md4nKLZucSeM6TVEdaCsR2Ja1Aj2kf7JQk6w=";
+
+  installPhase = ''
+    runHook preInstall
+    install -Dt $out/themes themes/material_you.yaml
+    runHook postInstall
+  '';
+
+  passthru.isHomeAssistantTheme = true;
+
+  meta = {
+    description = "Material Design 3 Theme for Home Assistant";
+    homepage = "https://github.com/Nerwyn/material-you-theme";
+    changelog = "https://github.com/Nerwyn/material-you-theme/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jpinz ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a92df04ddae7..2fd1b75e67c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7931,6 +7931,13 @@ with pkgs;
     )
   );
 
+  home-assistant-themes = lib.recurseIntoAttrs (
+    lib.packagesFromDirectoryRecursive {
+      inherit callPackage;
+      directory = ../servers/home-assistant/themes;
+    }
+  );
+
   home-assistant-cli = callPackage ../servers/home-assistant/cli.nix { };
 
   _surrealdbPackage = ../by-name/su/surrealdb/package.nix;
