From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] animdl: drop
Date: Sat, 15 Aug 2026 23:14:46 +0000
Message-ID: <553151.patch.3b7413d417e9@nixpkgs.nixlore.dev>
In-Reply-To: <553151@nixpkgs.nixlore.dev>
References: <553151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553151/commits/3b7413d417e926e68694ecbf0e8cecfe86cad3bf
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unmaintained upstream since June 2024, and none of its scraper
providers work anymore. Its only in-tree consumer, adl, was dropped
in the preceding commit.

Also drops the now-dangling 'animdl' recommendation from the
anime-downloader removal message.

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 pkgs/by-name/an/animdl/package.nix | 66 ------------------------------
 pkgs/top-level/aliases.nix         |  3 +-
 2 files changed, 2 insertions(+), 67 deletions(-)
 delete mode 100644 pkgs/by-name/an/animdl/package.nix

diff --git a/pkgs/by-name/an/animdl/package.nix b/pkgs/by-name/an/animdl/package.nix
deleted file mode 100644
index 99dc42e8e962..000000000000
--- a/pkgs/by-name/an/animdl/package.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3Packages,
-}:
-python3Packages.buildPythonApplication {
-  pname = "animdl";
-  version = "1.7.27";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "justfoolingaround";
-    repo = "animdl";
-    # Using the commit hash because upstream does not have releases. https://github.com/justfoolingaround/animdl/issues/277
-    rev = "c7c3b79198e66695e0bbbc576f9d9b788616957f";
-    hash = "sha256-kn6vCCFhJNlruxoO+PTHVIwTf1E5j1aSdBhrFuGzUq4=";
-  };
-
-  pythonRemoveDeps = [
-    "comtypes" # windows only
-  ];
-
-  pythonRelaxDeps = [
-    "click"
-    "cssselect"
-    "httpx"
-    "lxml"
-    "packaging"
-    "pycryptodomex"
-    "regex"
-    "rich"
-    "tqdm"
-    "yarl"
-  ];
-
-  build-system = with python3Packages; [
-    poetry-core
-  ];
-
-  dependencies = with python3Packages; [
-    anchor-kr
-    anitopy
-    click
-    cssselect
-    httpx
-    lxml
-    packaging
-    pkginfo
-    pycryptodomex
-    pyyaml
-    regex
-    rich
-    tqdm
-    yarl
-  ];
-
-  doCheck = true;
-
-  meta = {
-    description = "Highly efficient, powerful and fast anime scraper";
-    homepage = "https://github.com/justfoolingaround/animdl";
-    license = lib.licenses.gpl3Only;
-    mainProgram = "animdl";
-    maintainers = with lib.maintainers; [ passivelemon ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5237b01e5775..abd613fd630d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -303,7 +303,8 @@ mapAliases {
   androidndkPkgs_26 = throw "androidndkPkgs_26 has been removed, as it is EOL"; # Added 2025-08-09
   andromeda-gtk-theme = throw "'andromeda-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   anew = throw "'anew' has been removed, as it has been unmaintained upstream since March 2022"; # Added 2026-01-01
-  anime-downloader = throw "'anime-downloader' has been removed as it was broken and unmaintained. Consider using 'animdl' instead"; # Added 2026-05-03
+  animdl = throw "'animdl' has been removed as it was unmaintained upstream since June 2024 and its scraper providers no longer work"; # Added 2026-08-16
+  anime-downloader = throw "'anime-downloader' has been removed as it was broken and unmaintained"; # Added 2026-05-03
   anonymousPro = anonymous-pro-fonts; # Added 2026-02-08
   ansible-later = throw "ansible-later has been discontinued. The author recommends switching to ansible-lint"; # Added 2025-08-24
   ansible_2_16 = throw "ansible_2_16 has been removed, as it is EOL"; # Added 2025-11-10
