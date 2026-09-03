From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mediafire-dl: drop
Date: Thu, 03 Sep 2026 09:03:39 +0000
Message-ID: <559456.patch.d195ac866a00@nixpkgs.nixlore.dev>
In-Reply-To: <559456@nixpkgs.nixlore.dev>
References: <559456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559456/commits/d195ac866a00677eac7fd2da9fa36248752eb240
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Owner archived it: https://github.com/Juvenal-Yescas/mediafire-dl
---
 .../python-modules/mediafire-dl/default.nix   | 37 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/development/python-modules/mediafire-dl/default.nix

diff --git a/pkgs/development/python-modules/mediafire-dl/default.nix b/pkgs/development/python-modules/mediafire-dl/default.nix
deleted file mode 100644
index 9c3b31399984..000000000000
--- a/pkgs/development/python-modules/mediafire-dl/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonPackage,
-  requests,
-  six,
-  tqdm,
-}:
-
-buildPythonPackage {
-  pname = "mediafire-dl";
-  version = "unstable-2023-09-07";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "Juvenal-Yescas";
-    repo = "mediafire-dl";
-    rev = "bf9d461f43c5d5dc2900e08bcd4202a597a07ca0";
-    hash = "sha256-9qACTNMkO/CH/qB6WiggIKwSiFIccgU7CH0UeGUaFb4=";
-  };
-
-  propagatedBuildInputs = [
-    requests
-    six
-    tqdm
-  ];
-
-  pythonImportsCheck = [ "mediafire_dl" ];
-
-  meta = {
-    description = "Simple command-line script to download files from mediafire based on gdown";
-    homepage = "https://github.com/Juvenal-Yescas/mediafire-dl";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ euxane ];
-    mainProgram = "mediafire-dl";
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 2779c801ec9d..158bc6f23967 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -401,6 +401,7 @@ mapAliases {
   mdformat-tables = throw "'mdformat-tables' has been archived and replaced by 'mdformat-gfm"; # added 2025-01-25
   MDP = throw "'MDP' has been renamed to/replaced by 'mdp'"; # Converted to throw 2025-10-29
   MechanicalSoup = throw "'MechanicalSoup' has been renamed to/replaced by 'mechanicalsoup'"; # Converted to throw 2025-10-29
+  mediafire-dl = throw "'mediafire-dl' has been removed because it was archived upstream."; # Added 2026-09-02
   meld3 = throw "'meld3' has been removed because it was unused and unmaintained upstream"; # added 2026-06-08
   memcached = throw "'memcached' has been renamed to/replaced by 'python-memcached'"; # Converted to throw 2025-10-29
   memory_profiler = throw "'memory_profiler' has been renamed to/replaced by 'memory-profiler'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 624cbb6d9c27..da0fddbe7f28 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10627,8 +10627,6 @@ self: super: with self; {
 
   mediafile = callPackage ../development/python-modules/mediafile { };
 
-  mediafire-dl = callPackage ../development/python-modules/mediafire-dl { };
-
   mediapy = callPackage ../development/python-modules/mediapy { };
 
   mediawiki-langcodes = callPackage ../development/python-modules/mediawiki-langcodes { };
