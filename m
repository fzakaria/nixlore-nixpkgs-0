From: "Mikilio" <official.mikilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] rosec: init at 0.0.28
Date: Tue, 12 May 2026 17:05:52 +0000
Message-ID: <519494.patch.c2ff24dedf61@nixpkgs.nixlore.dev>
In-Reply-To: <519494@nixpkgs.nixlore.dev>
References: <519494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519494/commits/c2ff24dedf6149479854f6ab62b487460b4444ff
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrapped in symlinkJoin so optional providers can be composed into
lib/rosec/providers via the `provider` parameter.
The PAM module is built from contrib/pam.

https://github.com/jmylchreest/rosec
---
 pkgs/by-name/ro/rosec/package.nix | 119 ++++++++++++++++++++++++++++++
 1 file changed, 119 insertions(+)
 create mode 100644 pkgs/by-name/ro/rosec/package.nix

diff --git a/pkgs/by-name/ro/rosec/package.nix b/pkgs/by-name/ro/rosec/package.nix
new file mode 100644
index 000000000000..1eeb7470ede8
--- /dev/null
+++ b/pkgs/by-name/ro/rosec/package.nix
@@ -0,0 +1,119 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  stdenv,
+  autoPatchelfHook,
+  symlinkJoin,
+  pam,
+  dbus,
+  wayland,
+  libxkbcommon,
+  nixosTests,
+  nix-update-script,
+  provider ? [ ],
+}:
+symlinkJoin (
+  finalAttrs:
+  let
+    inherit (finalAttrs) version;
+
+    src = fetchFromGitHub {
+      owner = "jmylchreest";
+      repo = "rosec";
+      tag = "v${version}";
+      hash = "sha256-qs6WjgiK2AFhGlbsl85fEmVaWr/aw5pOIaKw68rsLZ0=";
+    };
+
+    rosecPam = stdenv.mkDerivation {
+      pname = "pam_rosec";
+      inherit version src;
+      sourceRoot = "${src.name}/contrib/pam";
+
+      buildInputs = [ pam ];
+
+      makeFlags = [
+        "PREFIX=$(out)"
+        "ROSEC_PAM_UNLOCK_PATH=${rosecCore}/libexec/rosec/rosec-pam-unlock"
+      ];
+
+      installPhase = ''
+        runHook preInstall
+        install -Dm755 pam_rosec.so "$out/lib/security/pam_rosec.so"
+        runHook postInstall
+      '';
+    };
+
+    rosecCore = rustPlatform.buildRustPackage {
+      pname = "rosec-unwrapped";
+      inherit version src;
+
+      cargoHash = "sha256-kE3qpdQGvXtjlospxSeoyPIUNyioLq5Ao5y94yIsjMs=";
+
+      nativeBuildInputs = [
+        autoPatchelfHook
+        dbus
+      ];
+
+      runtimeDependencies = [
+        libxkbcommon
+        wayland
+      ];
+
+      buildInputs = [
+        stdenv.cc.cc.lib
+      ];
+
+      preCheck = ''
+        export $(dbus-launch --config-file=${dbus}/share/dbus-1/session.conf)
+      '';
+
+      postInstall = ''
+        mkdir -p $out/libexec/rosec
+        mkdir -p $out/lib/rosec/providers
+        mkdir -p $out/share/dbus-1/system.d
+        mkdir -p $out/share/systemd/user
+
+        mv $out/bin/rosec-pam-unlock $out/libexec/rosec/
+
+        # `rosec enable` writes the D-Bus, systemd user unit and xdg portal
+        # registrations to $XDG_CONFIG_HOME and $XDG_DATA_HOME, which are
+        # redirected into the output here.
+        XDG_CONFIG_HOME=$out/lib XDG_DATA_HOME=$out/share $out/bin/rosec enable
+      '';
+    };
+  in
+  {
+    pname = "rosec";
+    version = "0.0.28";
+
+    paths = [
+      rosecCore
+      rosecPam
+    ]
+    ++ provider;
+
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    passthru = {
+      tests = { inherit (nixosTests) rosec; };
+      inherit rosecCore src version;
+      updateScript = nix-update-script {
+        extraArgs = [
+          "--subpackage"
+          "rosecCore"
+        ];
+      };
+    };
+
+    meta = {
+      description = "Secrets daemon implementing the freedesktop.org Secret Service API with modular backend providers";
+      homepage = "https://github.com/jmylchreest/rosec";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ mikilio ];
+      platforms = lib.platforms.linux;
+      mainProgram = "rosec";
+    };
+  }
+)
