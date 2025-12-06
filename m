From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] yt-dlp-ejs: drop patch, update upstream
Date: Sat, 06 Dec 2025 18:42:02 +0000
Message-ID: <468490.patch.2e74c42b86e9@nixpkgs.nixlore.dev>
In-Reply-To: <468490@nixpkgs.nixlore.dev>
References: <468490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468490/commits/2e74c42b86e905779c616f05dd6fe52949af85bf
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They adopted our patch to directly invoke pnpm as binary if available.
See https://github.com/yt-dlp/ejs/pull/35.
---
 .../python-modules/yt-dlp-ejs/default.nix       |  9 ++-------
 .../python-modules/yt-dlp-ejs/pnpm-cmd.patch    | 17 -----------------
 2 files changed, 2 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/development/python-modules/yt-dlp-ejs/pnpm-cmd.patch

diff --git a/pkgs/development/python-modules/yt-dlp-ejs/default.nix b/pkgs/development/python-modules/yt-dlp-ejs/default.nix
index b5e5cf10ba43..4faccb9358c6 100644
--- a/pkgs/development/python-modules/yt-dlp-ejs/default.nix
+++ b/pkgs/development/python-modules/yt-dlp-ejs/default.nix
@@ -16,20 +16,15 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "yt-dlp";
     repo = "ejs";
-    rev = "4f1d91dbb11a49c1b666609ff2119753191fd875";
-    hash = "sha256-p1jWAALPNfhjiJV6NOWvV8VZ5w8p7eZsTc9JApiq0DM=";
+    rev = "3e76dde15323725c7bb0e31ef78a8964156142ce";
+    hash = "sha256-lyQyZo9Hbb03Hp8A7e5emR7Yz5hic3UaOyYOXRCFcio=";
   };
 
-  patches = [
-    ./pnpm-cmd.patch
-  ];
-
   pnpmDeps = pnpm.fetchDeps {
     inherit
       pname
       version
       src
-      patches
       ;
     fetcherVersion = 2;
     hash = "sha256-3hhwKUzfdlKmth4uRlfBSdxEOIfhAVaq2PZIOHWGWiM=";
diff --git a/pkgs/development/python-modules/yt-dlp-ejs/pnpm-cmd.patch b/pkgs/development/python-modules/yt-dlp-ejs/pnpm-cmd.patch
deleted file mode 100644
index 5e3fd863b133..000000000000
--- a/pkgs/development/python-modules/yt-dlp-ejs/pnpm-cmd.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/pnpm.py b/pnpm.py
-index ef897f2..71c1f13 100755
---- a/pnpm.py
-+++ b/pnpm.py
-@@ -43,7 +43,11 @@ def build_pnpm():
-     package_manager = data["packageManager"]
-     env = os.environ.copy()
- 
--    if deno := shutil.which("deno"):
-+    if pnpm := shutil.which("pnpm"):
-+        name = "pnpm"
-+        cmd = [pnpm]
-+
-+    elif deno := shutil.which("deno"):
-         name = "deno"
-         env["DENO_NO_UPDATE_CHECK"] = "1"
-         cmd = [
