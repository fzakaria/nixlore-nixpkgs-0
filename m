From: "Armel Cloarec" <armel@armelclo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ffvship: init at 4.0.2
Date: Sat, 20 Dec 2025 15:32:46 +0000
Message-ID: <472730.patch.b4f1ca41c4d7@nixpkgs.nixlore.dev>
In-Reply-To: <472730@nixpkgs.nixlore.dev>
References: <472730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472730/commits/b4f1ca41c4d76228c5c129f7b6776caa79771f52
X-GitHub-Login: ArmelClo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/video/ffvship/default.nix |  5 +++
 pkgs/tools/video/ffvship/ffvship.nix | 52 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 3 files changed, 59 insertions(+)
 create mode 100644 pkgs/tools/video/ffvship/default.nix
 create mode 100644 pkgs/tools/video/ffvship/ffvship.nix

diff --git a/pkgs/tools/video/ffvship/default.nix b/pkgs/tools/video/ffvship/default.nix
new file mode 100644
index 000000000000..593d159f0b3b
--- /dev/null
+++ b/pkgs/tools/video/ffvship/default.nix
@@ -0,0 +1,5 @@
+{ callPackage, stdenv }:
+{
+  rocm = callPackage ./ffvship.nix { gpuBackend = "rocm"; };
+  cuda = callPackage ./ffvship.nix { gpuBackend = "cuda"; };
+}
diff --git a/pkgs/tools/video/ffvship/ffvship.nix b/pkgs/tools/video/ffvship/ffvship.nix
new file mode 100644
index 000000000000..adc8ed7064be
--- /dev/null
+++ b/pkgs/tools/video/ffvship/ffvship.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  clangStdenv,
+  fetchFromGitHub,
+  pkg-config,
+  ffms,
+  ffmpeg-headless,
+  vship,
+  gpuBackend ? "rocm",
+}:
+# ffvship needs a valid GPU backend
+assert builtins.elem gpuBackend [
+  "cuda"
+  "rocm"
+];
+clangStdenv.mkDerivation (finalAttrs: {
+  pname = "ffvship";
+  version = "4.0.2";
+
+  src = fetchFromGitHub {
+    owner = "Line-fr";
+    repo = "Vship";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-enRdz0oryvERGYKpymKJLmtxThXR0NFkiinvkNAVxi0=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    ffms
+    ffmpeg-headless
+    vship.${gpuBackend}
+  ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  buildFlags = "buildFFVSHIP";
+
+  meta = {
+    description = "CLI for Vship";
+    homepage = "https://github.com/Line-fr/Vship";
+    changelog = "https://github.com/Line-fr/Vship/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      armelclo
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "FFVship";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3023ae35b5c5..8278445f2752 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6284,6 +6284,8 @@ with pkgs;
     haskellPackages.callPackage ../tools/misc/fffuu { }
   );
 
+  ffvship = recurseIntoAttrs (import ../tools/video/ffvship { inherit callPackage stdenv; });
+
   flow = callPackage ../development/tools/analysis/flow {
     ocamlPackages = ocaml-ng.ocamlPackages.overrideScope (
       self: super: {
