From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] analyze-build: drop
Date: Sat, 24 Oct 2026 18:44:32 +0000
Message-ID: <578429.patch.3f3694ec7c8f@nixpkgs.nixlore.dev>
In-Reply-To: <578429@nixpkgs.nixlore.dev>
References: <578429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578429/commits/3f3694ec7c8f5fcaf862f76d8a287c4cca2b763e
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/analyze-build/package.nix | 46 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 2 files changed, 1 insertion(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/an/analyze-build/package.nix

diff --git a/pkgs/by-name/an/analyze-build/package.nix b/pkgs/by-name/an/analyze-build/package.nix
deleted file mode 100644
index ade71f80790f..000000000000
--- a/pkgs/by-name/an/analyze-build/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  llvmPackages,
-  python3,
-}:
-let
-  inherit (llvmPackages) clang-unwrapped;
-in
-python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "analyze-build";
-  inherit (clang-unwrapped) version;
-
-  pyproject = false;
-
-  src = clang-unwrapped + "/bin";
-
-  dontUnpack = true;
-
-  dependencies = with python3.pkgs; [
-    libscanbuild
-  ];
-
-  installPhase = ''
-    mkdir -p "$out/bin"
-    install "$src/analyze-build" "$out/bin/"
-  '';
-
-  makeWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    (lib.makeBinPath [ clang-unwrapped ])
-  ];
-
-  meta = {
-    description = "run Clang static analyzer against a project with compilation database";
-    homepage = "https://github.com/llvm/llvm-project/tree/llvmorg-${finalAttrs.version}/clang/tools/scan-build-py/";
-    mainProgram = "scan-build";
-    license = with lib.licenses; [
-      asl20
-      llvm-exception
-    ];
-    maintainers = [ ];
-    platforms = lib.intersectLists python3.meta.platforms clang-unwrapped.meta.platforms;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 00bc6b45c62e..c96f16e29bd7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -299,6 +299,7 @@ mapAliases {
   amber-theme = throw "'amber-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   amdvlk = throw "'amdvlk' has been removed since it was deprecated by AMD. Its replacement, RADV, is enabled by default."; # Added 2025-09-20
   ams-lv2 = throw "'ams-lv2' has been removed due to being archived upstream."; # Added 2025-10-26
+  analyze-build = throw "'analyze-build' hase been removed a a stand-alone binary, please use 'clang-tools' instead."; # Added 2026-10-24
   ananicy = throw "'ananicy' has been removed due to being archived upstream. Use ananicy-cpp instead."; # Added 2026-07-14
   android-udev-rules = throw "'android-udev-rules' has been removed due to being superseded by built-in systemd uaccess rules."; # Added 2025-10-21
   androidndkPkgs_21 = throw "androidndkPkgs_21 has been removed, as it is EOL"; # Added 2025-08-09
