From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.connectrpc: 0.11.1 -> 0.12.1
Date: Sat, 24 Oct 2026 12:49:37 +0000
Message-ID: <578312.patch.d66c845614f7@nixpkgs.nixlore.dev>
In-Reply-To: <578312@nixpkgs.nixlore.dev>
References: <578312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578312/commits/d66c845614f7ca0d45a7839ea6cdaf3953aac972
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/connectrpc/connect-py/releases/tag/v0.12.1
---
 .../python-modules/connectrpc/default.nix           | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/connectrpc/default.nix b/pkgs/development/python-modules/connectrpc/default.nix
index 817fd0ab6dc8..a0528662ed49 100644
--- a/pkgs/development/python-modules/connectrpc/default.nix
+++ b/pkgs/development/python-modules/connectrpc/default.nix
@@ -22,19 +22,22 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "connectrpc";
-  version = "0.11.1";
+  version = "0.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "connectrpc";
     repo = "connect-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Z0ltm1HZH2hFhKiAMaaoz9EVqzbxASLZ6wRpQx9XU0Q=";
+    hash = "sha256-tAI5zk0yzse7463mm78B6VGVnc/WCQ06iKyovWdoRK0=";
   };
 
-  build-system = [
-    uv-build
-  ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "timeout = 1800  # 30 min" 'timeout = "1800"'
+  '';
+
+  build-system = [ uv-build ];
 
   dependencies = [
     # Upstream pins protobuf-py to this exact version; bump the two together.
