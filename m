From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisrs: 0.1.30 -> 0.2.0
Date: Thu, 05 Nov 2026 16:06:58 +0000
Message-ID: <583670.patch.070cfbbfc083@nixpkgs.nixlore.dev>
In-Reply-To: <583670@nixpkgs.nixlore.dev>
References: <583670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583670/commits/070cfbbfc0834ecb367f7d143b17e969acb29b41
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include the embedded Inter font license, resolve the systemd daemon path, and provide wl-clipboard at runtime. Direct NixOS setup users to declarative uinput configuration instead of offering imperative system changes.

Assisted-by: Codex (gpt-6.1-sol)
---
 .../wh/whisrs/nixos-uinput-setup.patch        | 19 ++++++++++++++
 pkgs/by-name/wh/whisrs/package.nix            | 26 ++++++++++++++++---
 2 files changed, 41 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/wh/whisrs/nixos-uinput-setup.patch

diff --git a/pkgs/by-name/wh/whisrs/nixos-uinput-setup.patch b/pkgs/by-name/wh/whisrs/nixos-uinput-setup.patch
new file mode 100644
index 000000000000..5ea7788892f5
--- /dev/null
+++ b/pkgs/by-name/wh/whisrs/nixos-uinput-setup.patch
@@ -0,0 +1,19 @@
+diff --git a/src/cli/tui/screens/setup.rs b/src/cli/tui/screens/setup.rs
+index a432cd1..3c2be77 100644
+--- a/src/cli/tui/screens/setup.rs
++++ b/src/cli/tui/screens/setup.rs
+@@ -1678,6 +1678,14 @@ impl Setup {
+                 text: "the rule is in: log out and back in for the input group".into(),
+                 fix: None,
+             },
++            Uinput::Denied | Uinput::Other(_) if std::path::Path::new("/etc/NIXOS").exists() => CheckRow {
++                label: "uinput",
++                mark: Mark::ToDo,
++                text: "Enable hardware.uinput.enable and add your user to the uinput group \
++                       in your NixOS configuration. Rebuild, then log out and back in."
++                    .into(),
++                fix: None,
++            },
+             Uinput::Denied => CheckRow {
+                 label: "uinput",
+                 mark: Mark::ToDo,
diff --git a/pkgs/by-name/wh/whisrs/package.nix b/pkgs/by-name/wh/whisrs/package.nix
index 2891f11b3902..493e17569ad8 100644
--- a/pkgs/by-name/wh/whisrs/package.nix
+++ b/pkgs/by-name/wh/whisrs/package.nix
@@ -6,17 +6,19 @@
   cmake,
   installShellFiles,
   llvmPackages,
+  makeWrapper,
   pkg-config,
 
   alsa-lib,
   libxkbcommon,
+  wl-clipboard,
 
   nix-update-script,
   versionCheckHook,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "whisrs";
-  version = "0.1.30";
+  version = "0.2.0";
 
   __structuredAttrs = true;
 
@@ -24,14 +26,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "y0sif";
     repo = "whisrs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mGY4efAUOydHVPSQfVmadpla6cnQYEgK6CpZHJzbz3A=";
+    hash = "sha256-lQsKX0mj9MRW06kGTVRw4CsuY7+CNA/MfdmF88dJAlE=";
   };
 
-  cargoHash = "sha256-JxY41Z5HvfsgFdWH5Ec4WQ4SMYy8M3h9al3GxDyTaSY=";
+  cargoHash = "sha256-ZckDvQFoQ6JchmBcpfto/qQ2s1m4pXspal3OXY/uVAs=";
 
   nativeBuildInputs = [
     cmake
     installShellFiles
+    makeWrapper
     llvmPackages.clang
     pkg-config
     rustPlatform.bindgenHook
@@ -42,14 +45,26 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxkbcommon
   ];
 
+  patches = [ ./nixos-uinput-setup.patch ];
+
   # contrib/99-whisrs.rules is deliberately not installed: it grants /dev/uinput
   # to the `input` group and would override the `uinput` group set by NixOS's
   # hardware.uinput.enable. Users should enable that option instead.
   postInstall = ''
+    substituteInPlace contrib/whisrs.service \
+      --replace-fail 'ExecStart=whisrsd' "ExecStart=$out/bin/whisrsd"
+    install -Dm644 src/overlay/font/OFL.txt $out/share/licenses/whisrs/OFL.txt
     installManPage contrib/whisrs.1 contrib/whisrsd.1
     install -Dm644 contrib/whisrs.service -t $out/lib/systemd/user
   '';
 
+  postFixup = ''
+    for program in whisrs whisrsd; do
+      wrapProgram $out/bin/$program \
+        --prefix PATH : ${lib.makeBinPath [ wl-clipboard ]}
+    done
+  '';
+
   versionCheckProgram = "${placeholder "out"}/bin/whisrsd";
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
@@ -59,7 +74,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Voice-to-text dictation daemon that types transcriptions into the focused window";
     homepage = "https://github.com/y0sif/whisrs";
-    license = lib.licenses.mit;
+    license = with lib.licenses; [
+      mit
+      ofl
+    ];
     mainProgram = "whisrs";
     maintainers = with lib.maintainers; [ otavio ];
     platforms = lib.platforms.linux;
