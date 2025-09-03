From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] spicedb-zed: move to pkgs/by-name
Date: Wed, 03 Sep 2025 17:15:51 +0000
Message-ID: <439915.patch.fb03576605b4@nixpkgs.nixlore.dev>
In-Reply-To: <439915@nixpkgs.nixlore.dev>
References: <439915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439915/commits/fb03576605b4721cb3911821b5755852ad894741
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spicedb-zed/package.nix | 50 +++++++++++++++++++++++++
 pkgs/servers/spicedb/zed.nix            | 50 -------------------------
 pkgs/top-level/all-packages.nix         |  2 -
 3 files changed, 50 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/sp/spicedb-zed/package.nix
 delete mode 100644 pkgs/servers/spicedb/zed.nix

diff --git a/pkgs/by-name/sp/spicedb-zed/package.nix b/pkgs/by-name/sp/spicedb-zed/package.nix
new file mode 100644
index 000000000000..a0ab08a1200b
--- /dev/null
+++ b/pkgs/by-name/sp/spicedb-zed/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "zed";
+  version = "0.30.2";
+
+  src = fetchFromGitHub {
+    owner = "authzed";
+    repo = "zed";
+    rev = "v${version}";
+    hash = "sha256-ftSgp0zxUmSTJ7lFHxFdebKrCKbsRocDkfabVpyQ5Kg=";
+  };
+
+  vendorHash = "sha256-2AkknaufRhv79c9WQtcW5oSwMptkR+FB+1/OJazyGSM=";
+
+  ldflags = [ "-X 'github.com/jzelinskie/cobrautil/v2.Version=${src.rev}'" ];
+
+  preCheck = ''
+    export NO_COLOR=true
+  '';
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --cmd zed \
+      --bash <($out/bin/zed completion bash) \
+      --fish <($out/bin/zed completion fish) \
+      --zsh <($out/bin/zed completion zsh)
+  '';
+
+  meta = with lib; {
+    description = "Command line for managing SpiceDB";
+    mainProgram = "zed";
+    longDescription = ''
+      SpiceDB is an open-source permissions database inspired by
+      Google Zanzibar. zed is the command line client for SpiceDB.
+    '';
+    homepage = "https://authzed.com/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      squat
+      thoughtpolice
+    ];
+  };
+}
diff --git a/pkgs/servers/spicedb/zed.nix b/pkgs/servers/spicedb/zed.nix
deleted file mode 100644
index a0ab08a1200b..000000000000
--- a/pkgs/servers/spicedb/zed.nix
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
-  pname = "zed";
-  version = "0.30.2";
-
-  src = fetchFromGitHub {
-    owner = "authzed";
-    repo = "zed";
-    rev = "v${version}";
-    hash = "sha256-ftSgp0zxUmSTJ7lFHxFdebKrCKbsRocDkfabVpyQ5Kg=";
-  };
-
-  vendorHash = "sha256-2AkknaufRhv79c9WQtcW5oSwMptkR+FB+1/OJazyGSM=";
-
-  ldflags = [ "-X 'github.com/jzelinskie/cobrautil/v2.Version=${src.rev}'" ];
-
-  preCheck = ''
-    export NO_COLOR=true
-  '';
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = ''
-    installShellCompletion --cmd zed \
-      --bash <($out/bin/zed completion bash) \
-      --fish <($out/bin/zed completion fish) \
-      --zsh <($out/bin/zed completion zsh)
-  '';
-
-  meta = with lib; {
-    description = "Command line for managing SpiceDB";
-    mainProgram = "zed";
-    longDescription = ''
-      SpiceDB is an open-source permissions database inspired by
-      Google Zanzibar. zed is the command line client for SpiceDB.
-    '';
-    homepage = "https://authzed.com/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      squat
-      thoughtpolice
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 07bd6b3735c6..5431fe4da66a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5239,8 +5239,6 @@ with pkgs;
     callPackage ../development/tools/misc/coreboot-toolchain { }
   );
 
-  spicedb-zed = callPackage ../servers/spicedb/zed.nix { };
-
   tamarin-prover = (
     callPackage ../applications/science/logic/tamarin-prover {
       # 2025-03-07: dependency fclabels doesn't compile with GHC >= 9.8
