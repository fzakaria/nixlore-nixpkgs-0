From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/40] gotrue: move to by-name
Date: Thu, 21 Aug 2025 16:51:17 +0000
Message-ID: <435614.patch.61b4cfbd6ee9@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/61b4cfbd6ee992d7c955e97d38ef564b6c4049dd
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotrue/package.nix     | 37 ++++++++++++++++++++++++++
 pkgs/tools/security/gotrue/default.nix | 37 --------------------------
 pkgs/top-level/all-packages.nix        |  2 --
 3 files changed, 37 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/go/gotrue/package.nix
 delete mode 100644 pkgs/tools/security/gotrue/default.nix

diff --git a/pkgs/by-name/go/gotrue/package.nix b/pkgs/by-name/go/gotrue/package.nix
new file mode 100644
index 000000000000..6bff0c026a2a
--- /dev/null
+++ b/pkgs/by-name/go/gotrue/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "gotrue";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "netlify";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-9h6CyCY7741tJR+qWDLwgPkAtE/kmaoTqlXEY+mOW58=";
+  };
+
+  vendorHash = "sha256-x96+l9EBzYplGRFHsfQazSjqZs35bdXQEJv3pBuaJVo=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/netlify/gotrue/cmd.Version=${version}"
+  ];
+
+  # integration tests require network access
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/netlify/gotrue";
+    description = "SWT based API for managing users and issuing SWT tokens";
+    mainProgram = "gotrue";
+    changelog = "https://github.com/netlify/gotrue/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ urandom ];
+  };
+}
diff --git a/pkgs/tools/security/gotrue/default.nix b/pkgs/tools/security/gotrue/default.nix
deleted file mode 100644
index 6bff0c026a2a..000000000000
--- a/pkgs/tools/security/gotrue/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "gotrue";
-  version = "1.0.1";
-
-  src = fetchFromGitHub {
-    owner = "netlify";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-9h6CyCY7741tJR+qWDLwgPkAtE/kmaoTqlXEY+mOW58=";
-  };
-
-  vendorHash = "sha256-x96+l9EBzYplGRFHsfQazSjqZs35bdXQEJv3pBuaJVo=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X=github.com/netlify/gotrue/cmd.Version=${version}"
-  ];
-
-  # integration tests require network access
-  doCheck = false;
-
-  meta = with lib; {
-    homepage = "https://github.com/netlify/gotrue";
-    description = "SWT based API for managing users and issuing SWT tokens";
-    mainProgram = "gotrue";
-    changelog = "https://github.com/netlify/gotrue/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ urandom ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1c2b27c1dea4..dfc514d882da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15363,8 +15363,6 @@ with pkgs;
     binutils-arm-embedded = pkgsCross.arm-embedded.buildPackages.binutils;
   };
 
-  gotrue = callPackage ../tools/security/gotrue { };
-
   helmfile-wrapped = helmfile.override {
     inherit (kubernetes-helm-wrapped.passthru) pluginsDir;
   };
