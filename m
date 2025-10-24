From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/22] instawow: move to by-name/
Date: Fri, 24 Oct 2025 23:58:14 +0000
Message-ID: <455402.patch.cc333161fb1d@nixpkgs.nixlore.dev>
In-Reply-To: <455402@nixpkgs.nixlore.dev>
References: <455402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455402/commits/cc333161fb1d8a3428ab0440fb71317cde2606db
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/instawow/package.nix | 54 ++++++++++++++++++++++++++++
 pkgs/games/instawow/default.nix      | 54 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 --
 3 files changed, 54 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/in/instawow/package.nix
 delete mode 100644 pkgs/games/instawow/default.nix

diff --git a/pkgs/by-name/in/instawow/package.nix b/pkgs/by-name/in/instawow/package.nix
new file mode 100644
index 000000000000..8a947eff0e16
--- /dev/null
+++ b/pkgs/by-name/in/instawow/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  plugins ? [ ],
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "instawow";
+  version = "6.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "layday";
+    repo = "instawow";
+    tag = "v${version}";
+    hash = "sha256-NFs8+BUXJEn64TDojG/xkH1O+zZurv0PWY+YDhu2mQY=";
+  };
+
+  extras = [ ]; # Disable GUI, most dependencies are not packaged.
+
+  nativeBuildInputs = with python3.pkgs; [
+    hatchling
+    hatch-vcs
+  ];
+  propagatedBuildInputs =
+    with python3.pkgs;
+    [
+      aiohttp
+      aiohttp-client-cache
+      attrs
+      cattrs
+      click
+      diskcache
+      iso8601
+      loguru
+      packaging
+      pluggy
+      prompt-toolkit
+      rapidfuzz
+      truststore
+      typing-extensions
+      yarl
+    ]
+    ++ plugins;
+
+  meta = {
+    homepage = "https://github.com/layday/instawow";
+    description = "World of Warcraft add-on manager CLI and GUI";
+    mainProgram = "instawow";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ seirl ];
+  };
+}
diff --git a/pkgs/games/instawow/default.nix b/pkgs/games/instawow/default.nix
deleted file mode 100644
index 36d8e6b3cdc4..000000000000
--- a/pkgs/games/instawow/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-  plugins ? [ ],
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "instawow";
-  version = "6.0.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "layday";
-    repo = "instawow";
-    tag = "v${version}";
-    sha256 = "sha256-NFs8+BUXJEn64TDojG/xkH1O+zZurv0PWY+YDhu2mQY=";
-  };
-
-  extras = [ ]; # Disable GUI, most dependencies are not packaged.
-
-  nativeBuildInputs = with python3.pkgs; [
-    hatchling
-    hatch-vcs
-  ];
-  propagatedBuildInputs =
-    with python3.pkgs;
-    [
-      aiohttp
-      aiohttp-client-cache
-      attrs
-      cattrs
-      click
-      diskcache
-      iso8601
-      loguru
-      packaging
-      pluggy
-      prompt-toolkit
-      rapidfuzz
-      truststore
-      typing-extensions
-      yarl
-    ]
-    ++ plugins;
-
-  meta = with lib; {
-    homepage = "https://github.com/layday/instawow";
-    description = "World of Warcraft add-on manager CLI and GUI";
-    mainProgram = "instawow";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ seirl ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e5ba669cde58..229a9935b59c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5028,8 +5028,6 @@ with pkgs;
     indradb-client
     ;
 
-  instawow = callPackage ../games/instawow/default.nix { };
-
   irony-server = callPackage ../development/tools/irony-server {
     # The repository of irony to use -- must match the version of the employed emacs
     # package.  Wishing we could merge it into one irony package, to avoid this issue,
