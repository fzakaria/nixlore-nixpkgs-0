From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/40] gowitness: move to by-name
Date: Thu, 21 Aug 2025 16:51:15 +0000
Message-ID: <435614.patch.af5e7a53c98d@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/af5e7a53c98d8c8d0f7ceb296c05458255c8dee5
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gowitness/package.nix     | 33 +++++++++++++++++++++++
 pkgs/tools/security/gowitness/default.nix | 33 -----------------------
 pkgs/top-level/all-packages.nix           |  4 ---
 3 files changed, 33 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/go/gowitness/package.nix
 delete mode 100644 pkgs/tools/security/gowitness/default.nix

diff --git a/pkgs/by-name/go/gowitness/package.nix b/pkgs/by-name/go/gowitness/package.nix
new file mode 100644
index 000000000000..98283599f457
--- /dev/null
+++ b/pkgs/by-name/go/gowitness/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGo123Module,
+  fetchFromGitHub,
+}:
+
+buildGo123Module rec {
+  pname = "gowitness";
+  version = "3.0.5";
+
+  src = fetchFromGitHub {
+    owner = "sensepost";
+    repo = "gowitness";
+    tag = version;
+    hash = "sha256-oEEq4f5G0kOpaj4KORbVhZqW4RPkBXC33PXYUHhoMxo=";
+  };
+
+  vendorHash = "sha256-2hG+93LzJ+kUVCOXFGk83Asvn7zLWq2BSqrq+eOJhQ0=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = with lib; {
+    description = "Web screenshot utility";
+    homepage = "https://github.com/sensepost/gowitness";
+    changelog = "https://github.com/sensepost/gowitness/releases/tag/${version}";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ fab ];
+    mainProgram = "gowitness";
+  };
+}
diff --git a/pkgs/tools/security/gowitness/default.nix b/pkgs/tools/security/gowitness/default.nix
deleted file mode 100644
index 58e369c78a25..000000000000
--- a/pkgs/tools/security/gowitness/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "gowitness";
-  version = "3.0.5";
-
-  src = fetchFromGitHub {
-    owner = "sensepost";
-    repo = "gowitness";
-    tag = version;
-    hash = "sha256-oEEq4f5G0kOpaj4KORbVhZqW4RPkBXC33PXYUHhoMxo=";
-  };
-
-  vendorHash = "sha256-2hG+93LzJ+kUVCOXFGk83Asvn7zLWq2BSqrq+eOJhQ0=";
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  meta = with lib; {
-    description = "Web screenshot utility";
-    homepage = "https://github.com/sensepost/gowitness";
-    changelog = "https://github.com/sensepost/gowitness/releases/tag/${version}";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ fab ];
-    mainProgram = "gowitness";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26999dd5ecb3..a5d53065ffd2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15367,10 +15367,6 @@ with pkgs;
 
   gotrue-supabase = callPackage ../tools/security/gotrue/supabase.nix { };
 
-  gowitness = callPackage ../tools/security/gowitness {
-    buildGoModule = buildGo123Module;
-  };
-
   helmfile-wrapped = helmfile.override {
     inherit (kubernetes-helm-wrapped.passthru) pluginsDir;
   };
