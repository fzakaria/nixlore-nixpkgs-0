From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pinecone-plugin-assistant: init at 1.7.0
Date: Wed, 27 Aug 2025 12:33:46 +0000
Message-ID: <437499.patch.822886e58e68@nixpkgs.nixlore.dev>
In-Reply-To: <437499@nixpkgs.nixlore.dev>
References: <437499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437499/commits/822886e58e68c9b725b92e53e65fb138551df559
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pinecone-plugin-inference/default.nix     | 36 -------------------
 pkgs/top-level/python-packages.nix            |  2 --
 2 files changed, 38 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pinecone-plugin-inference/default.nix

diff --git a/pkgs/development/python-modules/pinecone-plugin-inference/default.nix b/pkgs/development/python-modules/pinecone-plugin-inference/default.nix
deleted file mode 100644
index a184093457bd..000000000000
--- a/pkgs/development/python-modules/pinecone-plugin-inference/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  buildPythonPackage,
-  lib,
-  fetchPypi,
-  poetry-core,
-  pinecone-plugin-interface,
-}:
-
-buildPythonPackage rec {
-  pname = "pinecone-plugin-inference";
-  version = "3.1.0";
-
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "pinecone_plugin_inference";
-    inherit version;
-    hash = "sha256-7/gmF44f5EhXe+L/PY27Byvvu9wtiI4hRiRSOhw3zY0=";
-  };
-
-  build-system = [
-    poetry-core
-  ];
-
-  dependencies = [
-    pinecone-plugin-interface
-  ];
-
-  meta = {
-    homepage = "https://www.pinecone.io/";
-    maintainers = with lib.maintainers; [ bot-wxt1221 ];
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.unix;
-    description = "Embeddings plugin for Pinecone SDK";
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9351c9e473ec..193a5e0f3ddf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11664,8 +11664,6 @@ self: super: with self; {
 
   pinecone-plugin-assistant = callPackage ../development/python-modules/pinecone-plugin-assistant { };
 
-  pinecone-plugin-inference = callPackage ../development/python-modules/pinecone-plugin-inference { };
-
   pinecone-plugin-interface = callPackage ../development/python-modules/pinecone-plugin-interface { };
 
   ping3 = callPackage ../development/python-modules/ping3 { };
