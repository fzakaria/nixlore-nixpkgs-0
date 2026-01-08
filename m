From: "fmotzet" <felix.motzet@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] awww: init at 0.11.2, add alias from swww
Date: Thu, 08 Jan 2026 11:55:01 +0000
Message-ID: <478051.patch.feae8ad3b553@nixpkgs.nixlore.dev>
In-Reply-To: <478051@nixpkgs.nixlore.dev>
References: <478051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478051/commits/feae8ad3b5536124690ffff4f1c1315b7fe8e2ff
X-GitHub-Login: fmotzet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awww/package.nix | 77 ++++++++++++++++++++++++++++++++
 pkgs/by-name/sw/swww/package.nix | 76 -------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 3 files changed, 78 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/by-name/aw/awww/package.nix
 delete mode 100644 pkgs/by-name/sw/swww/package.nix

diff --git a/pkgs/by-name/aw/awww/package.nix b/pkgs/by-name/aw/awww/package.nix
new file mode 100644
index 000000000000..e42df34d85f8
--- /dev/null
+++ b/pkgs/by-name/aw/awww/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  fetchFromGitea,
+  rustPlatform,
+  pkg-config,
+  lz4,
+  libxkbcommon,
+  installShellFiles,
+  makeWrapper,
+  procps,
+  scdoc,
+  wayland-protocols,
+  wayland-scanner,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "awww";
+  version = "0.11.2";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "LGFae";
+    repo = "awww";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-X2ptpXRo6ps5RxDe5RS7qfTaHWqBbBNw/aSdC2tzUG8=";
+  };
+
+  cargoHash = "sha256-5KZWsdo37NbFFkK8XFc0XI9iwBkpV8KsOaOc0y287Io=";
+
+  buildInputs = [
+    lz4
+    libxkbcommon
+    wayland-protocols
+    wayland-scanner
+  ];
+
+  doCheck = false; 
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+    makeWrapper
+    scdoc
+  ];
+
+  postInstall = ''
+    for f in doc/*.scd; do
+      local page="doc/$(basename "$f" .scd)"
+      scdoc < "$f" > "$page"
+      installManPage "$page"
+    done
+
+    installShellCompletion --cmd swww \
+      --bash completions/swww.bash \
+      --fish completions/swww.fish \
+      --zsh completions/_swww
+  '';
+
+  postFixup = ''
+    for program in $out/bin/*; do
+      wrapProgram $program \
+        --prefix PATH : "${lib.makeBinPath [ procps ]}"
+    done
+  '';
+
+  meta = {
+    description = "Efficient animated wallpaper daemon for wayland, controlled at runtime (formerly swww)";
+    homepage = "https://codeberg.org/LGFae/awww";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
+      mateodd25
+      donovanglover
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "swww";
+  };
+})
diff --git a/pkgs/by-name/sw/swww/package.nix b/pkgs/by-name/sw/swww/package.nix
deleted file mode 100644
index 80c85a72073f..000000000000
--- a/pkgs/by-name/sw/swww/package.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  pkg-config,
-  lz4,
-  libxkbcommon,
-  installShellFiles,
-  makeWrapper,
-  procps,
-  scdoc,
-  wayland-protocols,
-  wayland-scanner,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "swww";
-  version = "0.11.2";
-
-  src = fetchFromGitHub {
-    owner = "LGFae";
-    repo = "swww";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-X2ptpXRo6ps5RxDe5RS7qfTaHWqBbBNw/aSdC2tzUG8=";
-  };
-
-  cargoHash = "sha256-5KZWsdo37NbFFkK8XFc0XI9iwBkpV8KsOaOc0y287Io=";
-
-  buildInputs = [
-    lz4
-    libxkbcommon
-    wayland-protocols
-    wayland-scanner
-  ];
-
-  doCheck = false; # Integration tests do not work in sandbox environment
-
-  nativeBuildInputs = [
-    pkg-config
-    installShellFiles
-    makeWrapper
-    scdoc
-  ];
-
-  postInstall = ''
-    for f in doc/*.scd; do
-      local page="doc/$(basename "$f" .scd)"
-      scdoc < "$f" > "$page"
-      installManPage "$page"
-    done
-
-    installShellCompletion --cmd swww \
-      --bash completions/swww.bash \
-      --fish completions/swww.fish \
-      --zsh completions/_swww
-  '';
-
-  postFixup = ''
-    for program in $out/bin/*; do
-      wrapProgram $program \
-        --prefix PATH : "${lib.makeBinPath [ procps ]}"
-    done
-  '';
-
-  meta = {
-    description = "Efficient animated wallpaper daemon for wayland, controlled at runtime";
-    homepage = "https://github.com/LGFae/swww";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [
-      mateodd25
-      donovanglover
-    ];
-    platforms = lib.platforms.linux;
-    mainProgram = "swww";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2d3d3fdf8b7d..6c213dab1502 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1576,6 +1576,7 @@ mapAliases {
   swig4 = throw "'swig4' has been renamed to/replaced by 'swig'"; # Converted to throw 2025-10-27
   swiProlog = throw "'swiProlog' has been renamed to/replaced by 'swi-prolog'"; # Converted to throw 2025-10-27
   swiPrologWithGui = throw "'swiPrologWithGui' has been renamed to/replaced by 'swi-prolog-gui'"; # Converted to throw 2025-10-27
+  swww = warnAlias "'swww' has been renamed to 'awww' following upstream rename and move to Codeberg" awww; # Added 2026-01-08
   Sylk = throw "'Sylk' has been renamed to/replaced by 'sylk'"; # Converted to throw 2025-10-27
   symbiyosys = throw "'symbiyosys' has been renamed to/replaced by 'sby'"; # Converted to throw 2025-10-27
   syn2mas = throw "'syn2mas' has been removed. It has been integrated into the main matrix-authentication-service CLI as a subcommand: 'mas-cli syn2mas'."; # Added 2025-07-07
