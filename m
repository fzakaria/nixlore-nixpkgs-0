From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/40] gotrue-supabase: move to by-name
Date: Thu, 21 Aug 2025 16:51:16 +0000
Message-ID: <435614.patch.58aa71747c70@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/58aa71747c70e63ba53c81dd949d6e2e1853297c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotrue-supabase/package.nix | 45 +++++++++++++++++++++
 pkgs/tools/security/gotrue/supabase.nix     | 45 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 45 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/go/gotrue-supabase/package.nix
 delete mode 100644 pkgs/tools/security/gotrue/supabase.nix

diff --git a/pkgs/by-name/go/gotrue-supabase/package.nix b/pkgs/by-name/go/gotrue-supabase/package.nix
new file mode 100644
index 000000000000..4c21985ec1a6
--- /dev/null
+++ b/pkgs/by-name/go/gotrue-supabase/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  testers,
+  gotrue-supabase,
+}:
+
+buildGoModule rec {
+  pname = "auth";
+  version = "2.178.0";
+
+  src = fetchFromGitHub {
+    owner = "supabase";
+    repo = "auth";
+    rev = "v${version}";
+    hash = "sha256-slWPSlyiAxaxT0zXQrMCCfpVFeU3bWqflDu3n5WBGsk=";
+  };
+
+  vendorHash = "sha256-1SUih8uhHvxVf+gp5S4MJZctoxyUct3e/rRK/cZEfEI=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/supabase/auth/internal/utilities.Version=${version}"
+  ];
+
+  # integration tests require network to connect to postgres database
+  doCheck = false;
+
+  passthru.tests.version = testers.testVersion {
+    package = gotrue-supabase;
+    command = "auth version";
+    inherit version;
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/supabase/auth";
+    description = "JWT based API for managing users and issuing JWT tokens";
+    mainProgram = "auth";
+    changelog = "https://github.com/supabase/auth/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ urandom ];
+  };
+}
diff --git a/pkgs/tools/security/gotrue/supabase.nix b/pkgs/tools/security/gotrue/supabase.nix
deleted file mode 100644
index 4c21985ec1a6..000000000000
--- a/pkgs/tools/security/gotrue/supabase.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  testers,
-  gotrue-supabase,
-}:
-
-buildGoModule rec {
-  pname = "auth";
-  version = "2.178.0";
-
-  src = fetchFromGitHub {
-    owner = "supabase";
-    repo = "auth";
-    rev = "v${version}";
-    hash = "sha256-slWPSlyiAxaxT0zXQrMCCfpVFeU3bWqflDu3n5WBGsk=";
-  };
-
-  vendorHash = "sha256-1SUih8uhHvxVf+gp5S4MJZctoxyUct3e/rRK/cZEfEI=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/supabase/auth/internal/utilities.Version=${version}"
-  ];
-
-  # integration tests require network to connect to postgres database
-  doCheck = false;
-
-  passthru.tests.version = testers.testVersion {
-    package = gotrue-supabase;
-    command = "auth version";
-    inherit version;
-  };
-
-  meta = with lib; {
-    homepage = "https://github.com/supabase/auth";
-    description = "JWT based API for managing users and issuing JWT tokens";
-    mainProgram = "auth";
-    changelog = "https://github.com/supabase/auth/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ urandom ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5d53065ffd2..1c2b27c1dea4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15365,8 +15365,6 @@ with pkgs;
 
   gotrue = callPackage ../tools/security/gotrue { };
 
-  gotrue-supabase = callPackage ../tools/security/gotrue/supabase.nix { };
-
   helmfile-wrapped = helmfile.override {
     inherit (kubernetes-helm-wrapped.passthru) pluginsDir;
   };
