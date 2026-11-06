From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python3Packages.pyrituals: drop
Date: Fri, 06 Nov 2026 01:25:02 +0000
Message-ID: <583840.patch.e1b5d5e2ccc3@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/e1b5d5e2ccc3b57d22b7c35a4e75e53cf6f9b2f5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyrituals/default.nix      | 37 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyrituals/default.nix

diff --git a/pkgs/development/python-modules/pyrituals/default.nix b/pkgs/development/python-modules/pyrituals/default.nix
deleted file mode 100644
index b9e5ed8fa0e1..000000000000
--- a/pkgs/development/python-modules/pyrituals/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  aiohttp,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "pyrituals";
-  version = "0.0.7";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "milanmeu";
-    repo = "pyrituals";
-    tag = version;
-    hash = "sha256-nCyfwOONtpwRLFq3crRacmrWef6J3mOfKz4fvkOcb3g=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ aiohttp ];
-
-  # Project has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "pyrituals" ];
-
-  meta = {
-    description = "Python wrapper for the Rituals Perfume Genie API";
-    homepage = "https://github.com/milanmeu/pyrituals";
-    changelog = "https://github.com/milanmeu/pyrituals/releases/tag/${src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d66471f6a7fa..f6d4fac906f1 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -624,6 +624,7 @@ mapAliases {
   pyreadability = throw "'pyreadability' has been renamed to/replaced by 'readability-lxml'"; # Converted to throw 2025-10-29
   pyreaderwriterlock = throw "'pyreaderwriterlock' has been removed as it was unmaintained upstream"; # Added 2026-03-21
   pyRFC3339 = throw "'pyRFC3339' has been renamed to/replaced by 'pyrfc3339'"; # Converted to throw 2025-10-29
+  pyrituals = throw "'pyrituals' was removed because it was unmaintained and Home Assistant switched to ritualsgenie"; # Added 2026-11-06
   Pyro4 = throw "'Pyro4' has been renamed to/replaced by 'pyro4'"; # Converted to throw 2025-10-29
   Pyro5 = throw "'Pyro5' has been renamed to/replaced by 'pyro5'"; # Converted to throw 2025-10-29
   pyrogram = throw "'pyrogram' has been removed as it was archived upstream"; # Added 2026-03-21
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1c94b4a661ad..8d1bfc1eac9e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16252,8 +16252,6 @@ self: super: with self; {
 
   pyrisco = callPackage ../development/python-modules/pyrisco { };
 
-  pyrituals = callPackage ../development/python-modules/pyrituals { };
-
   pyrmvtransport = callPackage ../development/python-modules/pyrmvtransport { };
 
   pyro-api = callPackage ../development/python-modules/pyro-api { };
