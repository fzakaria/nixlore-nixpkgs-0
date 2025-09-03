From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] spicedb: move to pkgs/by-name
Date: Wed, 03 Sep 2025 17:15:50 +0000
Message-ID: <439915.patch.f587bb437690@nixpkgs.nixlore.dev>
In-Reply-To: <439915@nixpkgs.nixlore.dev>
References: <439915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439915/commits/f587bb437690779060eb55614433180994d32075
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spicedb/package.nix | 50 +++++++++++++++++++++++++++++
 pkgs/servers/spicedb/default.nix    | 50 -----------------------------
 pkgs/top-level/all-packages.nix     |  1 -
 3 files changed, 50 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/sp/spicedb/package.nix
 delete mode 100644 pkgs/servers/spicedb/default.nix

diff --git a/pkgs/by-name/sp/spicedb/package.nix b/pkgs/by-name/sp/spicedb/package.nix
new file mode 100644
index 000000000000..d7ac54e7cde0
--- /dev/null
+++ b/pkgs/by-name/sp/spicedb/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "spicedb";
+  version = "1.45.3";
+
+  src = fetchFromGitHub {
+    owner = "authzed";
+    repo = "spicedb";
+    rev = "v${version}";
+    hash = "sha256-V+JYWoZclA4agfqXl3oUhxdTlJXeuO3JQIPfqu2idy0=";
+  };
+
+  vendorHash = "sha256-hr+xIfPjlrH9igRsYeqNOPgx/jWhDfu73gA+/NoWWxI=";
+
+  ldflags = [
+    "-X 'github.com/jzelinskie/cobrautil/v2.Version=${src.rev}'"
+  ];
+
+  subPackages = [ "cmd/spicedb" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --cmd spicedb \
+      --bash <($out/bin/spicedb completion bash) \
+      --fish <($out/bin/spicedb completion fish) \
+      --zsh <($out/bin/spicedb completion zsh)
+  '';
+
+  meta = with lib; {
+    description = "Open source permission database";
+    longDescription = ''
+      SpiceDB is an open-source permissions database inspired by
+      Google Zanzibar.
+    '';
+    homepage = "https://authzed.com/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      squat
+      thoughtpolice
+    ];
+    mainProgram = "spicedb";
+  };
+}
diff --git a/pkgs/servers/spicedb/default.nix b/pkgs/servers/spicedb/default.nix
deleted file mode 100644
index d7ac54e7cde0..000000000000
--- a/pkgs/servers/spicedb/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-}:
-
-buildGoModule rec {
-  pname = "spicedb";
-  version = "1.45.3";
-
-  src = fetchFromGitHub {
-    owner = "authzed";
-    repo = "spicedb";
-    rev = "v${version}";
-    hash = "sha256-V+JYWoZclA4agfqXl3oUhxdTlJXeuO3JQIPfqu2idy0=";
-  };
-
-  vendorHash = "sha256-hr+xIfPjlrH9igRsYeqNOPgx/jWhDfu73gA+/NoWWxI=";
-
-  ldflags = [
-    "-X 'github.com/jzelinskie/cobrautil/v2.Version=${src.rev}'"
-  ];
-
-  subPackages = [ "cmd/spicedb" ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = ''
-    installShellCompletion --cmd spicedb \
-      --bash <($out/bin/spicedb completion bash) \
-      --fish <($out/bin/spicedb completion fish) \
-      --zsh <($out/bin/spicedb completion zsh)
-  '';
-
-  meta = with lib; {
-    description = "Open source permission database";
-    longDescription = ''
-      SpiceDB is an open-source permissions database inspired by
-      Google Zanzibar.
-    '';
-    homepage = "https://authzed.com/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      squat
-      thoughtpolice
-    ];
-    mainProgram = "spicedb";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e6905f92645..07bd6b3735c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5239,7 +5239,6 @@ with pkgs;
     callPackage ../development/tools/misc/coreboot-toolchain { }
   );
 
-  spicedb = callPackage ../servers/spicedb { };
   spicedb-zed = callPackage ../servers/spicedb/zed.nix { };
 
   tamarin-prover = (
