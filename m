From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wadgadget: fix typo in path
Date: Mon, 09 Nov 2026 02:07:50 +0000
Message-ID: <585221.patch.c56c6aa93b7d@nixpkgs.nixlore.dev>
In-Reply-To: <585221@nixpkgs.nixlore.dev>
References: <585221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585221/commits/c56c6aa93b7dc05180098c249ef898d5ee868523
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wadgadget/package.nix | 75 +++++++++++++++++++++++++++
 pkgs/by-name/wa/wadgaget/package.nix  | 75 ---------------------------
 2 files changed, 75 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/by-name/wa/wadgadget/package.nix
 delete mode 100644 pkgs/by-name/wa/wadgaget/package.nix

diff --git a/pkgs/by-name/wa/wadgadget/package.nix b/pkgs/by-name/wa/wadgadget/package.nix
new file mode 100644
index 000000000000..e3994f851e9a
--- /dev/null
+++ b/pkgs/by-name/wa/wadgadget/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  python3,
+  libpng,
+  libsixel,
+  libsndfile,
+  ncurses,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wadgadget";
+  version = "0.2";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "fragglet";
+    repo = "WadGadget";
+    tag = "wadgadget-${finalAttrs.version}";
+    hash = "sha256-61JzHqP0ltPry2KhgWl906y+YOYgIQDLqbcBFYbdko8=";
+  };
+
+  postPatch = ''
+    patchShebangs src/help/make_help.py
+
+    substituteInPlace src/wadgadget.c \
+      --replace-fail '"WadGadget version ?\n"' '"WadGadget version ${finalAttrs.version}\n"'
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    libpng
+    libsixel
+    libsndfile
+    ncurses
+  ];
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  enableParallelBuilding = true;
+
+  postInstall = ''
+    install -Dm444 wadgadget.svg -t $out/share/icons/hicolor/scalable/apps
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "wadgadget-(.*)"
+    ];
+  };
+
+  meta = {
+    description = "Terminal-based WAD editor for Doom-engine games";
+    homepage = "https://github.com/fragglet/WadGadget";
+    changelog = "https://github.com/fragglet/WadGadget/releases/tag/wadgadget-${finalAttrs.version}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.unix;
+    mainProgram = "wadgadget";
+  };
+})
diff --git a/pkgs/by-name/wa/wadgaget/package.nix b/pkgs/by-name/wa/wadgaget/package.nix
deleted file mode 100644
index e3994f851e9a..000000000000
--- a/pkgs/by-name/wa/wadgaget/package.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  python3,
-  libpng,
-  libsixel,
-  libsndfile,
-  ncurses,
-  versionCheckHook,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wadgadget";
-  version = "0.2";
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  src = fetchFromGitHub {
-    owner = "fragglet";
-    repo = "WadGadget";
-    tag = "wadgadget-${finalAttrs.version}";
-    hash = "sha256-61JzHqP0ltPry2KhgWl906y+YOYgIQDLqbcBFYbdko8=";
-  };
-
-  postPatch = ''
-    patchShebangs src/help/make_help.py
-
-    substituteInPlace src/wadgadget.c \
-      --replace-fail '"WadGadget version ?\n"' '"WadGadget version ${finalAttrs.version}\n"'
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    python3
-  ];
-
-  buildInputs = [
-    libpng
-    libsixel
-    libsndfile
-    ncurses
-  ];
-
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
-
-  enableParallelBuilding = true;
-
-  postInstall = ''
-    install -Dm444 wadgadget.svg -t $out/share/icons/hicolor/scalable/apps
-  '';
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "wadgadget-(.*)"
-    ];
-  };
-
-  meta = {
-    description = "Terminal-based WAD editor for Doom-engine games";
-    homepage = "https://github.com/fragglet/WadGadget";
-    changelog = "https://github.com/fragglet/WadGadget/releases/tag/wadgadget-${finalAttrs.version}";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ keenanweaver ];
-    platforms = lib.platforms.unix;
-    mainProgram = "wadgadget";
-  };
-})
