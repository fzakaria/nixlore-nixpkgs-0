From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kwm: init at 0.3.0
Date: Sat, 08 Aug 2026 05:52:19 +0000
Message-ID: <550395.patch.08fb2de605ed@nixpkgs.nixlore.dev>
In-Reply-To: <550395@nixpkgs.nixlore.dev>
References: <550395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550395/commits/08fb2de605ed9f2b7ec78a1fa270e9c60a70f2e5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kw/kwm/package.nix | 95 +++++++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix      |  1 -
 2 files changed, 95 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/kw/kwm/package.nix

diff --git a/pkgs/by-name/kw/kwm/package.nix b/pkgs/by-name/kw/kwm/package.nix
new file mode 100644
index 000000000000..e1fa4427238e
--- /dev/null
+++ b/pkgs/by-name/kw/kwm/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fcft,
+  kwim,
+  libxkbcommon,
+  nix-update-script,
+  pixman,
+  pkg-config,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  writeText,
+  zig_0_16,
+  conf ? null,
+}:
+
+let
+  zig = zig_0_16;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kwm";
+  version = "0.3.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "kewuaa";
+    repo = "kwm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hX76wTHPTgg5RAHILfd3CjRKPlgAwGSK3lG82IFoUUs=";
+  };
+
+  zigDeps = zig.fetchDeps {
+    inherit (finalAttrs) src pname version;
+    fetchAll = true;
+    hash = "sha256-Lz/Wcy40rxN81n/mBj4YJVbyGOolHzSFZMs93T1h0oQ=";
+  };
+
+  postPatch =
+    let
+      configFile =
+        if lib.isDerivation conf || builtins.isPath conf then conf else writeText "config.zon" conf;
+    in
+    ''
+      # Spawn kwim, the companion input manager, without relying on PATH
+      substituteInPlace src/kwm/seat.zig \
+        --replace-fail 'ctx.spawn(&.{ "kwim" })' 'ctx.spawn(&.{ "${lib.getExe kwim}" })'
+    ''
+    + lib.optionalString (conf != null) "cp ${configFile} config.zon";
+
+  postConfigure = ''
+    ln -s ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    wayland-scanner
+    zig
+  ];
+
+  buildInputs = [
+    fcft
+    libxkbcommon
+    pixman
+    wayland
+    wayland-protocols
+    wayland-scanner
+  ];
+
+  passthru = {
+    providedSessions = [ "kwm" ];
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "DWM-like dynamic tiling window manager implementing the river-window-management-v1 protocol";
+    homepage = "https://github.com/kewuaa/kwm";
+    changelog = "https://github.com/kewuaa/kwm/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      # Source code
+      gpl3Only
+
+      # Wayland protocols
+      mit
+
+      # Logo and icons
+      cc-by-sa-40
+    ];
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "kwm";
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4bd02871825e..bc8b0e588027 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1387,7 +1387,6 @@ mapAliases {
   kubo-migrator-all-fs-repo-migrations = throw "'kubo-migrator-all-fs-repo-migrations' has been renamed to/replaced by 'kubo-fs-repo-migrations'"; # Converted to throw 2025-10-27
   kup = throw "'kup' has been removed due to outdated KF5 dependencies. A Qt6 version is available at 'kdePackages.kup'."; # Added 2026-05-01
   kwalletcli = throw "'kwalletcli' has been removed, as Plasma 5 has reached end of life. A Qt6 version is available at 'kdePackages.kwallet' with the application 'kwallet-query'."; # Added 2026-05-14
-  kwm = throw "'kwm' has been removed since upstream is a 404"; # Added 2025-12-21
   ladspaH = warnAlias "'ladspaH' has been renamed to 'ladspa-header'" ladspa-header; # Added 2026-02-08
   languageMachines.frog = frog; # Added 2025-10-7
   languageMachines.frogdata = frogdata; # Added 2025-10-7
