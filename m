From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] smpmgr: include all smpclient transports
Date: Sat, 16 May 2026 02:22:45 +0000
Message-ID: <520696.patch.5471a6a1fef4@nixpkgs.nixlore.dev>
In-Reply-To: <520696@nixpkgs.nixlore.dev>
References: <520696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520696/commits/5471a6a1fef474aec83073f39af38f1641968cb2
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

smpclient 7.0.0 made the serial, BLE, and UDP transports optional.
Upstream's `smpmgr` pins `smpclient[all]`, so pull in all transports
via `smpclient.optional-dependencies.all` to keep the previous
behaviour.

Assisted-by: Claude Code (claude-opus-4-7)
---
 pkgs/by-name/sm/smpmgr/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sm/smpmgr/package.nix b/pkgs/by-name/sm/smpmgr/package.nix
index f229e3325e99..614514bbfa3b 100644
--- a/pkgs/by-name/sm/smpmgr/package.nix
+++ b/pkgs/by-name/sm/smpmgr/package.nix
@@ -27,11 +27,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "smpclient"
   ];
 
-  dependencies = with python3Packages; [
-    readchar
-    smpclient
-    typer
-  ];
+  dependencies =
+    with python3Packages;
+    [
+      readchar
+      smpclient
+      typer
+    ]
+    ++ smpclient.optional-dependencies.all;
 
   nativeCheckInputs = with python3Packages; [
     pytestCheckHook
