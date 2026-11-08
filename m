From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmfuse: drop
Date: Sun, 08 Nov 2026 20:26:33 +0000
Message-ID: <585088.patch.ceaae93b3c40@nixpkgs.nixlore.dev>
In-Reply-To: <585088@nixpkgs.nixlore.dev>
References: <585088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585088/commits/ceaae93b3c405eb11f3f5c962d31a7961a44189d
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package doesn't build anymore and multiple users upstream report the
software isn't working anymore with the upstream service https://github.com/rschroll/rmfuse/issues/45
---
 pkgs/by-name/rm/rmfuse/package.nix | 52 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 52 deletions(-)
 delete mode 100644 pkgs/by-name/rm/rmfuse/package.nix

diff --git a/pkgs/by-name/rm/rmfuse/package.nix b/pkgs/by-name/rm/rmfuse/package.nix
deleted file mode 100644
index 830fff401bf6..000000000000
--- a/pkgs/by-name/rm/rmfuse/package.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-}:
-
-python3.pkgs.buildPythonApplication {
-  pname = "rmfuse";
-  version = "0.2.3";
-
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "rschroll";
-    repo = "rmfuse";
-    rev = "3796b8610c8a965a60a417fc0bf8ea5200b71fd2";
-    hash = "sha256-W3kS6Kkmp8iWMOYFL7r1GyjSQvFotBXQCuTMK0vyHQ8=";
-  };
-
-  nativeBuildInputs = with python3.pkgs; [
-    poetry-core
-  ];
-
-  pythonRelaxDeps = [
-    "bidict"
-    "rmrl"
-    "xdg"
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    bidict
-    rmrl
-    rmcl
-    pyfuse3
-    xdg
-  ];
-
-  meta = {
-    description = "FUSE access to the reMarkable Cloud";
-    homepage = "https://github.com/rschroll/rmfuse";
-    license = lib.licenses.mit;
-    longDescription = ''
-      RMfuse provides access to your reMarkable Cloud files in the form of a
-      FUSE filesystem. These files are exposed either in their original format,
-      or as PDF files that contain your annotations. This lets you manage files
-      in the reMarkable Cloud using the same tools you use on your local
-      system.
-    '';
-    maintainers = [ ];
-    mainProgram = "rmfuse";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 06a3ae4b104f..d1b781ab5f72 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2401,6 +2401,7 @@ mapAliases {
   rke2_1_32 = throw "'rke2_1_32' has been removed from nixpkgs as it has reached end of life"; # Added 2026-04-04
   rke2_1_33 = throw "'rke2_1_33' has been removed from nixpkgs as it has reached end of life"; # Added 2026-09-02
   rl_json = throw "'rl_json' has been renamed to/replaced by 'tclPackages.rl_json'"; # Converted to throw 2025-10-27
+  rmfuse = throw "'rmfuse' has been removed from nixpkgs because it's not working with the upstream service anymore"; # Added 2026-11-08
   roam-research = throw "'roam-research' has been removed from nixpkgs due to lack of maintenance"; # Added 2026-08-14
   robo = throw "'robo' was removed due to lack of in-tree maintenance"; # Added 2026-10-18
   rockbox_utility = throw "'rockbox_utility' has been renamed to/replaced by 'rockbox-utility'"; # Converted to throw 2025-10-27
