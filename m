From: "nemeott" <123220311+nemeott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfait: init at 1.0.9
Date: Wed, 01 Jul 2026 01:03:51 +0000
Message-ID: <537252.patch.f08319e3887a@nixpkgs.nixlore.dev>
In-Reply-To: <537252@nixpkgs.nixlore.dev>
References: <537252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537252/commits/f08319e3887a2271c8933d26855fd4e056c53253
X-GitHub-Login: nemeott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfait/package.nix | 87 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 +
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/cf/cfait/package.nix

diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
new file mode 100644
index 000000000000..fb641c70faaf
--- /dev/null
+++ b/pkgs/by-name/cf/cfait/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libxkbcommon,
+  oniguruma,
+  vulkan-loader,
+  zstd,
+  stdenv,
+  wayland,
+  nix-update-script,
+  withGui ? false,
+}:
+
+let
+  rpathLibs = lib.optionals stdenv.hostPlatform.isLinux [
+    wayland
+    libxkbcommon
+    vulkan-loader
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "cfait${lib.optionalString withGui "-gui"}";
+  version = "1.0.9";
+
+  src = fetchFromGitHub {
+    owner = "trougnouf";
+    repo = "cfait";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8wbQdCWpyzOjawdp/78cKPiBixhLfU5OBUZvKW0i6yY=";
+  };
+
+  cargoHash = "sha256-wIMrfW2atR64xUd8li+dplK1qQW2tvA+Fim9kf+xAt4=";
+
+  buildFeatures = lib.optionals withGui [ "gui" ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    oniguruma
+    zstd
+  ]
+  ++ rpathLibs;
+
+  env = {
+    RUSTONIG_SYSTEM_LIBONIG = true;
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  postInstall = lib.optionalString withGui (
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      # patchelf generates an ELF that binutils' "strip" doesn't like:
+      #    strip: not enough room for program headers, try linking with -N
+      # As a workaround, strip manually before running patchelf.
+      # $STRIP -S $out/bin/cfait-gui
+
+      patchelf --add-rpath "${lib.makeLibraryPath rpathLibs}" $out/bin/cfait-gui
+    ''
+    + ''
+      # Remove TUI binary from GUI package to keep them separate
+      rm $out/bin/cfait
+    ''
+  );
+
+  dontPatchELF = true;
+
+  doCheck = false; # Some checks fail on NixOS
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Take control of your TODO list";
+    homepage = "https://github.com/trougnouf/cfait";
+    changelog = "https://github.com/trougnouf/cfait/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = with lib.licenses; [
+      ofl
+      agpl3Only
+      gpl3Only
+    ];
+    maintainers = with lib.maintainers; [ nemeott ];
+    mainProgram = "cfait${lib.optionalString withGui "-gui"}";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89e8ab34a9ae..5c2e116fe196 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8548,6 +8548,8 @@ with pkgs;
 
   cdxj-indexer = with python3Packages; toPythonApplication cdxj-indexer;
 
+  cfait-gui = callPackage ../by-name/cf/cfait/package.nix { withGui = true; };
+
   chromium = callPackage ../applications/networking/browsers/chromium (config.chromium or { });
 
   cni = callPackage ../applications/networking/cluster/cni { };
