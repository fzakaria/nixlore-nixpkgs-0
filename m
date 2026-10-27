From: "lethargii" <l.sevault@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neural-pixel: init at 0.9.6
Date: Tue, 27 Oct 2026 11:03:04 +0000
Message-ID: <579623.patch.d02e954caa08@nixpkgs.nixlore.dev>
In-Reply-To: <579623@nixpkgs.nixlore.dev>
References: <579623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579623/commits/d02e954caa08cc2b8c3a4dfb6c3934d46e470642
X-GitHub-Login: lethargii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neural-pixel/package.nix | 73 ++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/ne/neural-pixel/package.nix

diff --git a/pkgs/by-name/ne/neural-pixel/package.nix b/pkgs/by-name/ne/neural-pixel/package.nix
new file mode 100644
index 000000000000..38fc1bb249c3
--- /dev/null
+++ b/pkgs/by-name/ne/neural-pixel/package.nix
@@ -0,0 +1,73 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  wrapGAppsHook4,
+  gtk4,
+  sd ? stable-diffusion-cpp,
+  stable-diffusion-cpp,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "neural-pixel";
+  version = "0.9.6";
+
+  src = fetchFromGitHub {
+    owner = "Luiz-Alcantara";
+    repo = "Neural-Pixel";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Zos/rJLjqGjUaaU0Lg87cYB8QYvMvoHfVSNzcCkcAe4=";
+  };
+
+  __structuredAttrs = true;
+
+  postPatch = ''
+    substituteInPlace src/cmd_generator.c \
+    --replace-fail '		g_ptr_array_add(data->sd_cmd_array, g_strdup("./sd"));' \
+    '		g_ptr_array_add(data->sd_cmd_array, g_strdup("${sd}/bin/sd-cli"));'
+    substituteInPlace src/widgets_cb.c \
+    --replace-fail '		sd_bin = g_strdup("./sd");' \
+    '		sd_bin = g_strdup("${sd}/bin/sd-cli");'
+    substituteInPlace src/main.c \
+    --replace-fail '	gtk_css_provider_load_from_file (css_provider, g_file_new_for_path ("resources/styles.css"));' \
+    '	gtk_css_provider_load_from_file (css_provider, g_file_new_for_path ("${placeholder "out"}/share/neural_pixel/styles.css"));'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+  ];
+
+  strictDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm555 bin/neural_pixel $out/bin/neural_pixel
+    install -Dm644 resources/styles.css $out/share/neural_pixel/styles.css
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/neural_pixel --help > /dev/null
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "A simple GUI wrapper for stable-diffusion.cpp written using C and GTK 4";
+    homepage = "https://github.com/Luiz-Alcantara/Neural-Pixel";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ lethargii ];
+    changelog = "https://github.com/Luiz-Alcantara/Neural-Pixel/releases";
+    platforms = lib.platforms.linux;
+    mainProgram = "neural_pixel";
+  };
+})
