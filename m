From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tqdm-multiprocess: drop
Date: Fri, 09 Oct 2026 01:10:27 +0000
Message-ID: <571940.patch.4f0b8a6476bd@nixpkgs.nixlore.dev>
In-Reply-To: <571940@nixpkgs.nixlore.dev>
References: <571940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571940/commits/4f0b8a6476bdf0f85a5e54b30b8889552dc056ca
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last in-tree consumer dropped it in:
12bd33ea10ae89e0fee16d8d9eaaad550e972a11
---
 .../tqdm-multiprocess/default.nix             | 44 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 46 deletions(-)
 delete mode 100644 pkgs/development/python-modules/tqdm-multiprocess/default.nix

diff --git a/pkgs/development/python-modules/tqdm-multiprocess/default.nix b/pkgs/development/python-modules/tqdm-multiprocess/default.nix
deleted file mode 100644
index 34b80ec4deea..000000000000
--- a/pkgs/development/python-modules/tqdm-multiprocess/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools-scm,
-  tqdm,
-  colorama,
-}:
-
-buildPythonPackage {
-  pname = "tqdm-multiprocess";
-  version = "0.0.11";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "EleutherAI";
-    repo = "tqdm-multiprocess";
-    rev = "fccefc473595055bf3a5e74bcf8a75b3a9517638";
-    hash = "sha256-nQeFPwF5OasOYrVs7kLG/Uz6pf1FKxar4ygggo8s4ZM=";
-  };
-
-  build-system = [
-    setuptools-scm
-  ];
-
-  dependencies = [
-    colorama
-    tqdm
-  ];
-
-  pythonImportsCheck = [
-    "tqdm_multiprocess"
-  ];
-
-  # pypi is broken; github has no tags; the package haven't seen updates for years
-  passthru.updateScript = null;
-
-  meta = {
-    description = "Support multiple worker processes, each with multiple tqdm progress bars, displaying them cleanly through the main process";
-    homepage = "https://github.com/EleutherAI/tqdm-multiprocess";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.booxter ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 31524010dae4..0f5f724272c9 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -771,6 +771,7 @@ mapAliases {
   torchtnt-nightly = throw "'torchtnt-nightly' was only needed as a test dependency for 'torcheval', but these tests are no longer run"; # added 2025-11-12
   torchtune = throw "'torchtune' was removed because it is unmaintained upstream."; # added 2026-07-02
   torrent_parser = throw "'torrent_parser' has been renamed to/replaced by 'torrent-parser'"; # Converted to throw 2025-10-29
+  tqdm-multiprocess = throw "'tqdm-multiprocess' has been removed because it was unused"; # Added 2026-10-08
   tracing = throw "'tracing' has been removed because its source code has been removed"; # Added 2025-12-17
   treeo = throw "treeo has been removed because it has been marked as broken since 2023."; # Added 2025-10-11
   treex = throw "treex has been removed because it has transitively been marked as broken since 2023."; # Added 2025-10-11
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8ff48339de26..c83d1921af76 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21024,8 +21024,6 @@ self: super: with self; {
 
   tqdm = callPackage ../development/python-modules/tqdm { };
 
-  tqdm-multiprocess = callPackage ../development/python-modules/tqdm-multiprocess { };
-
   traceback2 = callPackage ../development/python-modules/traceback2 { };
 
   tracerite = callPackage ../development/python-modules/tracerite { };
