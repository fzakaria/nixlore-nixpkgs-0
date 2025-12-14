From: "LuckShiba" <luckshiba@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] dms-shell: 0.6.2 -> 1.0.2
Date: Sun, 14 Dec 2025 01:12:11 +0000
Message-ID: <470576.patch.f2d16d941875@nixpkgs.nixlore.dev>
In-Reply-To: <470576@nixpkgs.nixlore.dev>
References: <470576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470576/commits/f2d16d9418755e83c0c234a29df6656dffb4638b
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dms-shell/package.nix | 154 +++++++++++++++-----------
 1 file changed, 91 insertions(+), 63 deletions(-)

diff --git a/pkgs/by-name/dm/dms-shell/package.nix b/pkgs/by-name/dm/dms-shell/package.nix
index 5d49076a30c1..d317b77c9637 100644
--- a/pkgs/by-name/dm/dms-shell/package.nix
+++ b/pkgs/by-name/dm/dms-shell/package.nix
@@ -7,68 +7,96 @@
   procps,
   nix-update-script,
   bashNonInteractive,
+  fprintd,
+  kdePackages,
+  qt6,
 }:
 
-buildGoModule (finalAttrs: {
-  pname = "dms-shell";
-  version = "0.6.2";
-
-  src = fetchFromGitHub {
-    owner = "AvengeMedia";
-    repo = "DankMaterialShell";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-dLbiTWsKoF0if/Wqet/+L90ILdAaBqp+REGOou8uH3k=";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/core";
-
-  vendorHash = "sha256-nc4CvEPfJ6l16/zmhnXr1jqpi6BeSXd3g/51djbEfpQ=";
-
-  ldflags = [
-    "-w"
-    "-s"
-    "-X main.Version=${finalAttrs.version}"
-  ];
-
-  subPackages = [ "cmd/dms" ];
-
-  nativeBuildInputs = [
-    installShellFiles
-    makeWrapper
-  ];
-
-  postInstall = ''
-    mkdir -p $out/share/quickshell
-    cp -r ${finalAttrs.src}/quickshell $out/share/quickshell/dms
-
-    wrapProgram $out/bin/dms --add-flags "-c $out/share/quickshell/dms"
-
-    install -Dm644 ${finalAttrs.src}/quickshell/assets/systemd/dms.service \
-      $out/lib/systemd/user/dms.service
-    substituteInPlace $out/lib/systemd/user/dms.service \
-      --replace-fail /usr/bin/dms $out/bin/dms \
-      --replace-fail /usr/bin/pkill ${procps}/bin/pkill
-
-    substituteInPlace $out/share/quickshell/dms/Modules/Greetd/assets/dms-greeter \
-      --replace-fail /bin/bash ${bashNonInteractive}/bin/bash
-
-    installShellCompletion --cmd dms \
-      --bash <($out/bin/dms completion bash) \
-      --fish <($out/bin/dms completion fish) \
-      --zsh <($out/bin/dms completion zsh)
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Desktop shell for wayland compositors built with Quickshell & GO";
-    homepage = "https://danklinux.com";
-    changelog = "https://github.com/AvengeMedia/DankMaterialShell/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    teams = [ lib.teams.danklinux ];
-    mainProgram = "dms";
-    platforms = lib.platforms.linux;
-  };
-})
+buildGoModule (
+  finalAttrs:
+  let
+    qmlPkgs = with kdePackages; [
+      kirigami.unwrapped
+      sonnet
+      qtmultimedia
+    ];
+
+    qmlImportPath = lib.concatStringsSep ":" (map (o: "${o}/${qt6.qtbase.qtQmlPrefix}") qmlPkgs);
+    qtPluginPath = lib.concatStringsSep ":" (map (o: "${o}/${qt6.qtbase.qtPluginPrefix}") qmlPkgs);
+  in
+  {
+    pname = "dms-shell";
+    version = "1.0.2";
+
+    src = fetchFromGitHub {
+      owner = "AvengeMedia";
+      repo = "DankMaterialShell";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-rWjWYu5rs3ZOJ4YJpvIscBZSYu74thJHc0VYyYKJTUc=";
+    };
+
+    sourceRoot = "${finalAttrs.src.name}/core";
+
+    vendorHash = "sha256-2PCqiW4frxME8IlmwWH5ktznhd/G1bah5Ae4dp0HPTQ=";
+
+    ldflags = [
+      "-s"
+      "-w"
+      "-X main.Version=${finalAttrs.version}"
+    ];
+
+    subPackages = [ "cmd/dms" ];
+
+    nativeBuildInputs = [
+      installShellFiles
+      makeWrapper
+    ];
+
+    postInstall = ''
+      mkdir -p $out/share/quickshell/dms
+      cp -r ${finalAttrs.src}/quickshell/. $out/share/quickshell/dms/
+
+      install -D ${finalAttrs.src}/assets/dms-open.desktop \
+        $out/share/applications/dms-open.desktop
+      install -D ${finalAttrs.src}/core/assets/danklogo.svg \
+        $out/share/hicolor/scalable/apps/danklogo.svg
+
+      wrapProgram $out/bin/dms \
+        --add-flags "-c $out/share/quickshell/dms" \
+        --prefix "NIXPKGS_QT6_QML_IMPORT_PATH" ":" "${qmlImportPath}" \
+        --prefix "QT_PLUGIN_PATH" ":" "${qtPluginPath}"
+
+      install -Dm644 ${finalAttrs.src}/assets/systemd/dms.service \
+        $out/lib/systemd/user/dms.service
+
+      substituteInPlace $out/lib/systemd/user/dms.service \
+        --replace-fail /usr/bin/dms $out/bin/dms \
+        --replace-fail /usr/bin/pkill ${procps}/bin/pkill
+
+      substituteInPlace $out/share/quickshell/dms/Modules/Greetd/assets/dms-greeter \
+        --replace-fail /bin/bash ${bashNonInteractive}/bin/bash
+
+      substituteInPlace $out/share/quickshell/dms/assets/pam/fprint \
+        --replace-fail pam_fprintd.so ${fprintd}/lib/security/pam_fprintd.so
+
+      installShellCompletion --cmd dms \
+        --bash <($out/bin/dms completion bash) \
+        --fish <($out/bin/dms completion fish) \
+        --zsh <($out/bin/dms completion zsh)
+    '';
+
+    passthru = {
+      updateScript = nix-update-script { };
+    };
+
+    meta = {
+      description = "DankMaterialShell - Desktop shell for wayland compositors built with Quickshell & GO";
+      homepage = "https://danklinux.com";
+      changelog = "https://github.com/AvengeMedia/DankMaterialShell/releases/tag/v${finalAttrs.version}";
+      license = lib.licenses.mit;
+      teams = [ lib.teams.danklinux ];
+      mainProgram = "dms";
+      platforms = lib.platforms.linux;
+    };
+  }
+)
