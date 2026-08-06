From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tago: drop
Date: Thu, 06 Aug 2026 21:55:47 +0000
Message-ID: <550007.patch.bfce455cb9a8@nixpkgs.nixlore.dev>
In-Reply-To: <550007@nixpkgs.nixlore.dev>
References: <550007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550007/commits/bfce455cb9a8da6be9528271e1b42111fcd9dd47
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tago/default.nix           | 46 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 48 deletions(-)
 delete mode 100644 pkgs/development/python-modules/tago/default.nix

diff --git a/pkgs/development/python-modules/tago/default.nix b/pkgs/development/python-modules/tago/default.nix
deleted file mode 100644
index 392c3501527f..000000000000
--- a/pkgs/development/python-modules/tago/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  aiohttp,
-  buildPythonPackage,
-  fetchFromGitHub,
-  promise,
-  python-socketio,
-  requests,
-  websockets,
-}:
-
-buildPythonPackage rec {
-  pname = "tago";
-  version = "3.1.1";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "tago-io";
-    repo = "tago-sdk-python";
-    tag = "v${version}";
-    hash = "sha256-q1xcPF+oeQsCAZjeYTVY2aaKFmb8rCTWVikGxdpPQ28=";
-  };
-
-  pythonRelaxDeps = true;
-
-  propagatedBuildInputs = [
-    aiohttp
-    promise
-    python-socketio
-    requests
-    websockets
-  ];
-
-  # Project has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "tago" ];
-
-  meta = {
-    description = "Python module for interacting with Tago.io";
-    homepage = "https://github.com/tago-io/tago-sdk-python";
-    changelog = "https://github.com/tago-io/tago-sdk-python/releases/tag/v${version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 89905df849ab..8a4785701969 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -684,6 +684,7 @@ mapAliases {
   systembridge = throw "systembridge has been removed because it is unmaintained upstream"; # Added 2025-11-23
   systemd = throw "systemd was removed because it was misnamed; use systemd-python instead"; # added 2025-11-09
   sysv_ipc = throw "'sysv_ipc' has been renamed to/replaced by 'sysv-ipc'"; # Converted to throw 2025-10-29
+  tago = throw "'tago' has been removed because it was deprecated for tagoio-sdk"; # Added 2026-08-06
   tbats = throw "'tbats' has been removed due to lack of upstream maintenance"; # Added 2026-05-11
   tbm-utils = throw "'tbm-utils' has been removed as it is unmaintained since 2020"; # Added 2026-03-12
   tensorflow-bin_2 = throw "'tensorflow-bin_2' has been renamed to/replaced by 'tensorflow-bin'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd9289d69468..d2113b27f708 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19976,8 +19976,6 @@ self: super: with self; {
 
   tag-expressions = callPackage ../development/python-modules/tag-expressions { };
 
-  tago = callPackage ../development/python-modules/tago { };
-
   tagoio-sdk = callPackage ../development/python-modules/tagoio-sdk { };
 
   tahoma-api = callPackage ../development/python-modules/tahoma-api { };
