From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.orm: drop
Date: Wed, 27 Aug 2025 05:10:54 +0000
Message-ID: <437394.patch.6496761ae230@nixpkgs.nixlore.dev>
In-Reply-To: <437394@nixpkgs.nixlore.dev>
References: <437394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437394/commits/6496761ae2304bcf6aeff7d576a41aafbba3f8ce
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no maintainer, upstream archived.
---
 .../python-modules/orm/default.nix            | 51 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 53 deletions(-)
 delete mode 100644 pkgs/development/python-modules/orm/default.nix

diff --git a/pkgs/development/python-modules/orm/default.nix b/pkgs/development/python-modules/orm/default.nix
deleted file mode 100644
index 20825a18b550..000000000000
--- a/pkgs/development/python-modules/orm/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  aiomysql,
-  aiosqlite,
-  asyncpg,
-  buildPythonPackage,
-  databases,
-  fetchFromGitHub,
-  pythonOlder,
-  typesystem,
-}:
-
-buildPythonPackage rec {
-  pname = "orm";
-  version = "0.3.1";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchFromGitHub {
-    owner = "encode";
-    repo = "orm";
-    rev = version;
-    hash = "sha256-nlKEWdqttFnjBnXutlxTy9oILqFzKHKKPJpTtCUbJ5k=";
-  };
-
-  propagatedBuildInputs = [
-    aiomysql
-    aiosqlite
-    asyncpg
-    databases
-    typesystem
-  ];
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "typesystem==0.3.1" "typesystem"
-  '';
-
-  # Tests require databases
-  doCheck = false;
-
-  pythonImportsCheck = [ "orm" ];
-
-  meta = with lib; {
-    description = "Async ORM";
-    homepage = "https://github.com/encode/orm";
-    license = licenses.bsd3;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index fdb38432f1dd..c27a73739bbc 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -493,6 +493,7 @@ mapAliases ({
   opsdroid_get_image_size = opsdroid-get-image-size; # added 2023-10-16
   opentracing = throw "The opentracing Python module was removed due to being unmaintained upstream. Use OpenTelemetry instead."; # Added 2024-12-09
   ordereddict = throw "ordereddict has been removed because it is only useful on unsupported python versions."; # added 2022-05-28
+  orm = throw "orm has been removed as it is unmaintained"; # added 2025-08-27
   pafy = throw "pafy has been removed because it is unmaintained and only a dependency of mps-youtube, itself superseded by yewtube"; # Added 2023-01-19
   paho-mqtt_1 = throw "paho-mqtt_1 was removed because no package depends on it anymore"; # added 2025-03-05
   paho-mqtt_2 = paho-mqtt; # added 2025-03-05
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 63a2b6385f5d..b81ef755ba4f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11068,8 +11068,6 @@ self: super: with self; {
 
   orjson = callPackage ../development/python-modules/orjson { };
 
-  orm = callPackage ../development/python-modules/orm { };
-
   ormar = callPackage ../development/python-modules/ormar { };
 
   ormsgpack = callPackage ../development/python-modules/ormsgpack { };
