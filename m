From: "lethargii" <l.sevault@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotoba: init at 0.4.0
Date: Fri, 23 Oct 2026 14:16:43 +0000
Message-ID: <577890.patch.6f79be61af02@nixpkgs.nixlore.dev>
In-Reply-To: <577890@nixpkgs.nixlore.dev>
References: <577890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577890/commits/6f79be61af0259a12077d089ea67d1d7a4117da1
X-GitHub-Login: lethargii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kotoba/package.nix | 71 ++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/ko/kotoba/package.nix

diff --git a/pkgs/by-name/ko/kotoba/package.nix b/pkgs/by-name/ko/kotoba/package.nix
new file mode 100644
index 000000000000..61ecec2b85bd
--- /dev/null
+++ b/pkgs/by-name/ko/kotoba/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  rustPlatform,
+  cargo,
+  desktop-file-utils,
+  meson,
+  ninja,
+  pkg-config,
+  rustc,
+  wrapGAppsHook4,
+  libadwaita,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kotoba";
+  version = "0.4.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "haydn";
+    repo = "kotoba";
+    tag = finalAttrs.version;
+    hash = "sha256-gz4khHHbiHD+ivqqF0HosMlqVq1+hkfVb4oe3//mkAo=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-1Yz96KKS/Qm5h5L9OKrI2GgxGZvabHHfJrpuzd1jVLs=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cargo
+    desktop-file-utils
+    meson
+    ninja
+    pkg-config
+    rustc
+    rustPlatform.cargoSetupHook
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    libadwaita
+  ];
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/kotoba --help > /dev/null
+    runHook postInstallCheck
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    homepage = "https://gitlab.gnome.org/haydn/kotoba";
+    description = "Japanese–English dictionary";
+    maintainers = with lib.maintainers; [ lethargii ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    mainProgram = "kotoba";
+  };
+})
