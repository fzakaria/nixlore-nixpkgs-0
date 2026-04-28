From: "claymorwan" <claymorwan@fembois.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl_shimeji: init at 0-unstable-2026-04-28
Date: Tue, 28 Apr 2026 14:30:35 +0000
Message-ID: <514432.patch.b24fbb896454@nixpkgs.nixlore.dev>
In-Reply-To: <514432@nixpkgs.nixlore.dev>
References: <514432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514432/commits/b24fbb89645453bcf079b19b02b4a282d0af1137
X-GitHub-Login: claymorwan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wl/wl_shimeji-unwrapped/package.nix       | 57 +++++++++++++++++++
 pkgs/by-name/wl/wl_shimeji/package.nix        | 41 +++++++++++++
 2 files changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/wl/wl_shimeji-unwrapped/package.nix
 create mode 100644 pkgs/by-name/wl/wl_shimeji/package.nix

diff --git a/pkgs/by-name/wl/wl_shimeji-unwrapped/package.nix b/pkgs/by-name/wl/wl_shimeji-unwrapped/package.nix
new file mode 100644
index 000000000000..d97e9e21c125
--- /dev/null
+++ b/pkgs/by-name/wl/wl_shimeji-unwrapped/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  libarchive,
+  uthash,
+  python3,
+  python3Packages,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wl_shimeji-unwrapped";
+  version = "0-unstable-2026-04-28";
+
+  src = fetchFromGitHub {
+    owner = "CluelessCatBurger";
+    repo = "wl_shimeji";
+    rev = "8ae15cf7e56325b08708e1b8d851baef679962d1";
+    hash = "sha256-UBZXeuZJKGqbEK8Xwjs/Sk6JRktjBu4u6w5NGLjhuCs=";
+    leaveDotGit = true;
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    wayland
+    wayland-protocols
+    wayland-scanner
+    libarchive
+    uthash
+    python3
+  ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+  ];
+
+  preBuild = ''
+    substituteInPlace ./Makefile \
+    --replace-fail "\$(shell which python3)" "${lib.getExe' python3 "python3"}"
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Shimeji reimplementation for Wayland in C.";
+    homepage = "https://github.com/CluelessCatBurger/wl_shimeji";
+    mainProgram = "shimejictl";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ claymorwan ];
+  };
+})
diff --git a/pkgs/by-name/wl/wl_shimeji/package.nix b/pkgs/by-name/wl/wl_shimeji/package.nix
new file mode 100644
index 000000000000..22aa4274bb9d
--- /dev/null
+++ b/pkgs/by-name/wl/wl_shimeji/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  symlinkJoin,
+  wl_shimeji-unwrapped,
+  python3,
+  python3Packages,
+}:
+
+let
+  unwrapped = wl_shimeji-unwrapped;
+in
+symlinkJoin {
+  pname = "wl_shimeji";
+  inherit (unwrapped) version;
+
+  paths = [
+    unwrapped
+  ];
+
+  nativeBuildInputs = [
+    python3Packages.wrapPython
+  ];
+
+  pythonInputs = with python3Packages; [
+    pillow
+  ];
+
+  postBuild = ''
+    buildPythonPath "$pythonInputs"
+
+    wrapProgram $out/bin/shimejictl \
+      --prefix PATH : $program_PATH \
+      --set PYTHONHOME ${python3} \
+      --set PYTHONPATH $program_PYTHONPATH
+  '';
+
+  meta = unwrapped.meta // {
+    hydraPlatforms = [ ];
+    priority = (unwrapped.meta.priority or lib.meta.defaultPriority) - 1;
+  };
+}
