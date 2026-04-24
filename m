From: "ToasterUwU" <Aki@ToasterUwU.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xr-chaperone: init at 0-unstable-2026-05-20
Date: Fri, 24 Apr 2026 15:56:07 +0000
Message-ID: <513111.patch.34dc50acae62@nixpkgs.nixlore.dev>
In-Reply-To: <513111@nixpkgs.nixlore.dev>
References: <513111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513111/commits/34dc50acae62d59428d75fda54b572ed24ed8669
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xr-chaperone/package.nix | 52 ++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/xr/xr-chaperone/package.nix

diff --git a/pkgs/by-name/xr/xr-chaperone/package.nix b/pkgs/by-name/xr/xr-chaperone/package.nix
new file mode 100644
index 000000000000..d6937d28bbc8
--- /dev/null
+++ b/pkgs/by-name/xr/xr-chaperone/package.nix
@@ -0,0 +1,52 @@
+{
+  rustPlatform,
+  fetchFromGitHub,
+  autoPatchelfHook,
+  cmake,
+  gitMinimal,
+  python3,
+  openxr-loader,
+  libxkbcommon,
+  lib,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "xr-chaperone";
+  version = "0-unstable-2026-05-20";
+
+  src = fetchFromGitHub {
+    owner = "FrostyCoolSlug";
+    repo = "xr-chaperone";
+    rev = "a0351bd00f208e9f7c7917d413de2accbf9208eb";
+    hash = "sha256-d3h3xBxEMza4MmmpDiUCHeaC6MVg1yUwZjMCwBEyLos=";
+  };
+
+  cargoHash = "sha256-9uEosKwKGNruwxp/uslXj0WAFowY4Tu2CikWa2JiOf4=";
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    cmake
+    gitMinimal
+    python3
+  ];
+
+  buildInputs = [ openxr-loader ];
+
+  runtimeDependencies = [ libxkbcommon ];
+
+  postInstall = ''
+    install -m 444 -D resources/xr-chaperone.desktop $out/share/applications/xr-chaperone.desktop
+    install -m 444 -D resources/xr-chaperone.png $out/share/icons/hicolor/256x256/apps/xr-chaperone.png
+    install -m 444 -D resources/xr-chaperone.svg $out/share/icons/hicolor/scalable/apps/xr-chaperone.svg
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "VR Chaperone System for OpenXR ";
+    homepage = "https://github.com/FrostyCoolSlug/xr-chaperone";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "xr-chaperone";
+    maintainers = with lib.maintainers; [ toasteruwu ];
+  };
+})
