From: "VykosMolt" <illjaesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spoolman: fix static file responses with Starlette 1.0
Date: Sun, 06 Sep 2026 20:15:12 +0000
Message-ID: <560670.patch.cb8c4ea05f77@nixpkgs.nixlore.dev>
In-Reply-To: <560670@nixpkgs.nixlore.dev>
References: <560670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560670/commits/cb8c4ea05f77560c7e4e9ad44273a4e7b099668b
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starlette 1.0 removed the method argument of FileResponse, so every
asset request failed with a TypeError and the web UI never loaded.
Upstream fixed this in 0.24.

Fixes #556848

Assisted-by: Claude Code (Claude Fable 5.1)
Co-Authored-By: Claude Fable 5.1 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_017BRSfkVqsVtFHCs43Yo2KF
---
 pkgs/by-name/sp/spoolman/common.nix           | 19 +++++++++++------
 .../sp/spoolman/starlette-file-response.patch | 21 +++++++++++++++++++
 2 files changed, 34 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/sp/spoolman/starlette-file-response.patch

diff --git a/pkgs/by-name/sp/spoolman/common.nix b/pkgs/by-name/sp/spoolman/common.nix
index 95b160cba3c1..637c81cae246 100644
--- a/pkgs/by-name/sp/spoolman/common.nix
+++ b/pkgs/by-name/sp/spoolman/common.nix
@@ -1,15 +1,22 @@
-{ lib, fetchFromGitHub }:
+{
+  lib,
+  fetchFromGitHub,
+  applyPatches,
+}:
 let
   version = "0.23.1";
 in
 {
   inherit version;
 
-  src = fetchFromGitHub {
-    owner = "Donkie";
-    repo = "Spoolman";
-    rev = "v${version}";
-    hash = "sha256-Oa/cNmpc0hWRf0EQI5aXIE/p9//Sos5Nj3QFEjKgj5o=";
+  src = applyPatches {
+    src = fetchFromGitHub {
+      owner = "Donkie";
+      repo = "Spoolman";
+      rev = "v${version}";
+      hash = "sha256-Oa/cNmpc0hWRf0EQI5aXIE/p9//Sos5Nj3QFEjKgj5o=";
+    };
+    patches = [ ./starlette-file-response.patch ];
   };
 
   meta = {
diff --git a/pkgs/by-name/sp/spoolman/starlette-file-response.patch b/pkgs/by-name/sp/spoolman/starlette-file-response.patch
new file mode 100644
index 000000000000..e14d473a81cf
--- /dev/null
+++ b/pkgs/by-name/sp/spoolman/starlette-file-response.patch
@@ -0,0 +1,21 @@
+Starlette 1.0 removed the method argument of FileResponse.
+Fixed upstream in 0.24 as part of the client_v2 work.
+
+--- a/spoolman/client.py
++++ b/spoolman/client.py
+@@ -52,14 +52,13 @@
+         Works the same way, but if the client requests any index.html, we will return our tweaked index.html.
+         The tweaked index.html has all asset paths updated with the base path.
+         """
+-        method = scope["method"]
+         request_headers = Headers(scope=scope)
+ 
+         # If full_path points to a index.html, return our tweaked index.html
+         if Path(full_path).name == "index.html":
+             return Response(self.html, status_code=status_code, media_type="text/html")
+ 
+-        response = FileResponse(full_path, status_code=status_code, stat_result=stat_result, method=method)
++        response = FileResponse(full_path, status_code=status_code, stat_result=stat_result)
+         if self.is_not_modified(response.headers, request_headers):
+             return NotModifiedResponse(response.headers)
+         return response
