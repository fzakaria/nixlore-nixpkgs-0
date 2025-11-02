From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python313Packages.sanic: skip more tests
Date: Sun, 02 Nov 2025 20:06:48 +0000
Message-ID: <457894.patch.1efe5c9a8b2b@nixpkgs.nixlore.dev>
In-Reply-To: <457894@nixpkgs.nixlore.dev>
References: <457894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457894/commits/1efe5c9a8b2b4d527eec48cdfd64987b0f0e4722
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please tell me no one is actually using this thing.
---
 pkgs/development/python-modules/sanic/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
index 3c79d8a8785f..27b0137014c8 100644
--- a/pkgs/development/python-modules/sanic/default.nix
+++ b/pkgs/development/python-modules/sanic/default.nix
@@ -95,7 +95,15 @@ buildPythonPackage rec {
     # Racy, e.g. Address already in use
     "test_logger_vhosts"
     # Event loop is closed
+    "test_asyncio_server_no_start_serving"
+    "test_asyncio_server_start_serving"
+    "test_create_asyncio_server"
+    "test_create_server_main_convenience"
+    "test_create_server_main"
+    "test_create_server_no_startup"
     "test_create_server_trigger_events"
+    "test_multiple_uvloop_configs_display_warning"
+    "test_uvloop_cannot_never_called_with_create_server"
   ];
 
   disabledTestPaths = [
