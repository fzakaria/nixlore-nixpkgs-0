From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tahoma-api: drop
Date: Thu, 06 Aug 2026 22:00:26 +0000
Message-ID: <550009.patch.ad57cccd3f4b@nixpkgs.nixlore.dev>
In-Reply-To: <550009@nixpkgs.nixlore.dev>
References: <550009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550009/commits/ad57cccd3f4bd657406c1aba35d37492b651bc53
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tahoma-api/default.nix     | 32 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/development/python-modules/tahoma-api/default.nix

diff --git a/pkgs/development/python-modules/tahoma-api/default.nix b/pkgs/development/python-modules/tahoma-api/default.nix
deleted file mode 100644
index 17613c0bb39f..000000000000
--- a/pkgs/development/python-modules/tahoma-api/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  requests,
-}:
-
-buildPythonPackage rec {
-  pname = "tahoma-api";
-  version = "0.0.17";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "philklei";
-    repo = "tahoma-api";
-    rev = "v${version}";
-    hash = "sha256-YwOKSBlN4lNyS+hfdbQDUq1gc14FBof463ofxtUVLC4=";
-  };
-
-  propagatedBuildInputs = [ requests ];
-
-  # Project has no tests
-  doCheck = false;
-  pythonImportsCheck = [ "tahoma_api" ];
-
-  meta = {
-    description = "Python module to interface with Tahoma REST API";
-    homepage = "https://github.com/philklei/tahoma-api/";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 70253056c746..fac78031fbdb 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -729,6 +729,7 @@ mapAliases {
   systemd = throw "systemd was removed because it was misnamed; use systemd-python instead"; # added 2025-11-09
   sysv_ipc = throw "'sysv_ipc' has been renamed to/replaced by 'sysv-ipc'"; # Converted to throw 2025-10-29
   tago = throw "'tago' has been removed because it was deprecated for tagoio-sdk"; # Added 2026-08-06
+  tahoma-api = throw "'tahoma-api' has been removed due to lack of upstream maintenance"; # Added 2026-08-06
   tbats = throw "'tbats' has been removed due to lack of upstream maintenance"; # Added 2026-05-11
   tbm-utils = throw "'tbm-utils' has been removed as it is unmaintained since 2020"; # Added 2026-03-12
   tensorflow-bin_2 = throw "'tensorflow-bin_2' has been renamed to/replaced by 'tensorflow-bin'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index be24b563ea52..33290c704159 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20286,8 +20286,6 @@ self: super: with self; {
 
   tagoio-sdk = callPackage ../development/python-modules/tagoio-sdk { };
 
-  tahoma-api = callPackage ../development/python-modules/tahoma-api { };
-
   tailer = callPackage ../development/python-modules/tailer { };
 
   tailscale = callPackage ../development/python-modules/tailscale { };
