From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pinecone: 8.1.2 -> 9.1.0
Date: Thu, 23 Jul 2026 02:55:18 +0000
Message-ID: <544751.patch.9494ab4bd942@nixpkgs.nixlore.dev>
In-Reply-To: <544751@nixpkgs.nixlore.dev>
References: <544751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544751/commits/9494ab4bd9429e539b13873b1c2a6c7257823421
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pinecone/default.nix       | 39 ++++++++++---------
 1 file changed, 21 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/pinecone/default.nix b/pkgs/development/python-modules/pinecone/default.nix
index 871903f66127..86875c93cd1b 100644
--- a/pkgs/development/python-modules/pinecone/default.nix
+++ b/pkgs/development/python-modules/pinecone/default.nix
@@ -1,47 +1,50 @@
 {
   lib,
   buildPythonPackage,
-  certifi,
+  buildPackages,
   fetchFromGitHub,
-  hatchling,
+  httpx,
+  msgspec,
   orjson,
-  pinecone-plugin-assistant,
-  pinecone-plugin-interface,
-  python-dateutil,
-  typing-extensions,
-  urllib3,
+  rustPlatform,
 }:
 
 buildPythonPackage rec {
   pname = "pinecone";
-  version = "8.1.2";
+  version = "9.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pinecone-io";
     repo = "pinecone-python-client";
     tag = "v${version}";
-    hash = "sha256-VfoSW17Bx/eFlnSxUiQZsfY/y210/sKIF5df/kb2kTc=";
+    hash = "sha256-yWGW9qx4zb4FnDLXvtXREYXRO7e5Jk/KJoaQlpKMwpg=";
   };
 
-  build-system = [ hatchling ];
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-I3pIy9by+OHo6iU6OZp3VvJJPZOmJ/CYhkzoV8xHoMY=";
+  };
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  env.PROTOC = "${lib.getExe buildPackages.protobuf}";
 
   dependencies = [
-    certifi
+    httpx
+    msgspec
     orjson
-    pinecone-plugin-assistant
-    pinecone-plugin-interface
-    python-dateutil
-    typing-extensions
-    urllib3
   ];
 
   pythonImportsCheck = [ "pinecone" ];
 
   meta = {
-    description = "Pinecone python client";
+    description = "Pinecone Python SDK";
     homepage = "https://www.pinecone.io/";
-    changelog = "https://github.com/pinecone-io/pinecone-python-client/releases/tag/${src.tag}";
+    changelog = "https://github.com/pinecone-io/python-sdk/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ happysalada ];
   };
