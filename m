From: "AlphaJack" <19962243+AlphaJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rusticlone: init at 2.0.4
Date: Sat, 31 Oct 2026 13:26:10 +0000
Message-ID: <581405.patch.8ccbd45803eb@nixpkgs.nixlore.dev>
In-Reply-To: <581405@nixpkgs.nixlore.dev>
References: <581405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581405/commits/8ccbd45803eb5a7fd52e334c30208a8ea4f71afb
X-GitHub-Login: AlphaJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rusticlone/package.nix | 84 ++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/ru/rusticlone/package.nix

diff --git a/pkgs/by-name/ru/rusticlone/package.nix b/pkgs/by-name/ru/rusticlone/package.nix
new file mode 100644
index 000000000000..bb00c3f4acc3
--- /dev/null
+++ b/pkgs/by-name/ru/rusticlone/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  makeBinaryWrapper,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+  rustic,
+  rclone,
+  tzdata,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "rusticlone";
+  version = "2.0.4";
+
+  src = fetchFromGitHub {
+    owner = "AlphaJack";
+    repo = "rusticlone";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AcvErDMhGE3aWN0mQNRDIlOpUKIgarDfCp/Zp97ztSg=";
+  };
+
+  cargoHash = "sha256-dY2nn454PddLERLigo32OoT9wdm+Hkwav1XI1Odf/Zs=";
+
+  # the default self-update feature would replace the binary in the store
+  buildNoDefaultFeatures = true;
+  buildFeatures = [ "desktop" ];
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    installShellFiles
+  ];
+
+  useNextest = true;
+  cargoTestFlags = [ "--lib" ];
+  preCheck = ''
+    export TZDIR=${tzdata}/share/zoneinfo
+  '';
+
+  # rusticlone runs rustic, and rustic runs rclone for rclone: repositories
+  postInstall = ''
+    wrapProgram $out/bin/rusticlone --prefix PATH : ${
+      lib.makeBinPath [
+        rustic
+        rclone
+      ]
+    }
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    for dir in system user; do
+      install -Dm644 packaging/linux/rusticlone.service $out/lib/systemd/$dir/rusticlone.service
+      substituteInPlace $out/lib/systemd/$dir/rusticlone.service \
+        --replace-fail "ExecStart=%N" "ExecStart=$out/bin/rusticlone"
+    done
+    install -Dm644 packaging/linux/rusticlone.desktop -t $out/share/applications
+    install -Dm644 assets/images/logo.svg $out/share/icons/hicolor/scalable/apps/rusticlone.svg
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd rusticlone \
+      --bash <(COMPLETE=bash $out/bin/rusticlone) \
+      --zsh <(COMPLETE=zsh $out/bin/rusticlone) \
+      --fish <(COMPLETE=fish $out/bin/rusticlone)
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Scheduled 3-2-1-1-0 backups built on rustic profiles, with a web UI and notifications";
+    homepage = "https://github.com/AlphaJack/rusticlone";
+    changelog = "https://github.com/AlphaJack/rusticlone/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ alphajack ];
+    mainProgram = "rusticlone";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
