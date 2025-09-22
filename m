From: "Abus" <git@abus.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] asr-debugger: init 0.1.1
Date: Mon, 22 Sep 2025 06:05:54 +0000
Message-ID: <445149.patch.83bc8147c79e@nixpkgs.nixlore.dev>
In-Reply-To: <445149@nixpkgs.nixlore.dev>
References: <445149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445149/commits/83bc8147c79ecb485f95701d99edc4cc863fd252
X-GitHub-Login: abus-sh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asr-debugger/package.nix | 74 ++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/as/asr-debugger/package.nix

diff --git a/pkgs/by-name/as/asr-debugger/package.nix b/pkgs/by-name/as/asr-debugger/package.nix
new file mode 100644
index 000000000000..0eedefde4e3a
--- /dev/null
+++ b/pkgs/by-name/as/asr-debugger/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  libGL,
+  libxkbcommon,
+  u-config,
+  wayland,
+  wayland-protocols,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "asr-debugger";
+  version = "v0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "LiveSplit";
+    repo = "asr-debugger";
+    tag = finalAttrs.version;
+    hash = "sha256-8rZX2zFfafkdx+eIYGb8GwBhjTBO/FpWf9elXp9Ad0Y=";
+  };
+
+  cargoHash = "sha256-ju+IAn2s1u/UwYwECBD7gHCDX3PidcjMiwvXp4SFZnc=";
+
+  nativeBuildInputs = [
+    u-config
+    wayland-protocols
+    wayland
+  ];
+
+  addDlopenRunpaths = map (p: "${lib.getLib p}/lib") (
+    lib.optionals stdenv.hostPlatform.isLinux [
+      libxkbcommon
+      wayland
+      libGL
+    ]
+  );
+
+  addDlopenRunpathsPhase = ''
+    elfHasDynamicSection() {
+        patchelf --print-rpath "$1" >& /dev/null
+    }
+
+    while IFS= read -r -d $'\0' path ; do
+      elfHasDynamicSection "$path" || continue
+      for dep in $addDlopenRunpaths ; do
+        patchelf "$path" --add-rpath "$dep"
+      done
+    done < <(
+      for o in $(getAllOutputNames) ; do
+        find "''${!o}" -type f -and "(" -executable -or -iname '*.so' ")" -print0
+      done
+    )
+  '';
+
+  postPhases = lib.optionals stdenv.hostPlatform.isLinux [ "addDlopenRunpathsPhase" ];
+
+  doInstallCheck = true;
+
+  meta = {
+    description = "A debugger for LiveSplit One's new Auto Splitting Runtime.";
+    homepage = "https://github.com/LiveSplit/asr-debugger";
+    changelog = "https://github.com/LiveSplit/asr-debugger/releases/tag/${finalAttrs.version}";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [
+      abus-sh
+    ];
+    mainProgram = "asr-debugger";
+  };
+})
