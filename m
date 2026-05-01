From: "ElSebas41" <achavezaiquipa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] catppuccin-hyprland: init at 1.3
Date: Fri, 01 May 2026 00:59:04 +0000
Message-ID: <515253.patch.e5c239dbabb0@nixpkgs.nixlore.dev>
In-Reply-To: <515253@nixpkgs.nixlore.dev>
References: <515253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515253/commits/e5c239dbabb0a99927c2978675e14d68a0e469ef
X-GitHub-Login: ElSebas41
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ca/catppuccin-hyprland/package.nix        | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ca/catppuccin-hyprland/package.nix

diff --git a/pkgs/by-name/ca/catppuccin-hyprland/package.nix b/pkgs/by-name/ca/catppuccin-hyprland/package.nix
new file mode 100644
index 000000000000..7739a58a7631
--- /dev/null
+++ b/pkgs/by-name/ca/catppuccin-hyprland/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "catppuccin-hyprland";
+  version = "1.3";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "catppuccin";
+    repo = "hyprland";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jkk021LLjCLpWOaInzO4Klg6UOR4Sh5IcKdUxIn7Dis=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/themes
+    cp -rva $src/themes $out/share/themes/catppuccin-hyprland-themes
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Soothing pastel theme for Hyprland";
+    homepage = "https://github.com/catppuccin/hyprland";
+    changelog = "https://github.com/catppuccin/hyprland/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ElSebas41 ];
+    platforms = lib.platforms.all;
+  };
+})
