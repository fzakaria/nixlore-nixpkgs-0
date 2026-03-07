From: "Dr Serge" <git@random.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] wal-g: 3.0.5 -> 3.0.8, refactor into wal-g-pg with mysql variant
Date: Sat, 07 Mar 2026 01:21:02 +0000
Message-ID: <497414.patch.050bb4237866@nixpkgs.nixlore.dev>
In-Reply-To: <497414@nixpkgs.nixlore.dev>
References: <497414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497414/commits/050bb4237866c09e9dab37cdb3f4adaf0fd64986
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wal-g-pg/package.nix | 103 +++++++++++++++++++++++++++
 pkgs/by-name/wa/wal-g/package.nix    |  61 ----------------
 pkgs/top-level/all-packages.nix      |   6 ++
 3 files changed, 109 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/wa/wal-g-pg/package.nix
 delete mode 100644 pkgs/by-name/wa/wal-g/package.nix

diff --git a/pkgs/by-name/wa/wal-g-pg/package.nix b/pkgs/by-name/wa/wal-g-pg/package.nix
new file mode 100644
index 000000000000..2e08d38e38fa
--- /dev/null
+++ b/pkgs/by-name/wa/wal-g-pg/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  brotli,
+  libsodium,
+  installShellFiles,
+
+  # Build MySQL variant instead of PostgreSQL
+  mysql ? false,
+}:
+
+let
+  # Shared attributes for wal-g packages
+  wal-g-common = finalAttrs: {
+    version = "3.0.8";
+    src = fetchFromGitHub {
+      owner = "wal-g";
+      repo = "wal-g";
+      tag = "v${finalAttrs.version}";
+      sha256 = "1ssavyxf4kv135fvfdbvgk747h7qjaanqm6sm6n5jlvz6zfw4cl8";
+    };
+    vendorHash = "sha256-K2J/Hi8TQs+UhudgTWsAmPUHKnwKP3cmx21CvDTjs6M=";
+    nativeBuildInputs = [ installShellFiles ];
+    buildInputs = [
+      brotli
+      libsodium
+    ];
+
+    # Enable JSON v2 experiment required by wal-g 3.0.8
+    env.GOEXPERIMENT = "jsonv2";
+  };
+
+  # PostgreSQL variant (default)
+  wal-g-pg = buildGoModule (
+    finalAttrs:
+    wal-g-common finalAttrs
+    // {
+      pname = "wal-g-pg";
+      subPackages = [ "main/pg" ];
+
+      ldflags = [
+        "-s"
+        "-w"
+        "-X github.com/wal-g/wal-g/cmd/pg.walgVersion=${finalAttrs.version}"
+        "-X github.com/wal-g/wal-g/cmd/pg.gitRevision=${finalAttrs.src.rev}"
+      ];
+
+      postInstall = ''
+        mv $out/bin/pg $out/bin/wal-g-pg
+        ${lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+          installShellCompletion --cmd wal-g-pg \
+            --bash <($out/bin/wal-g-pg completion bash) \
+            --zsh <($out/bin/wal-g-pg completion zsh)
+        ''}
+      '';
+
+      meta = {
+        homepage = "https://github.com/wal-g/wal-g";
+        license = lib.licenses.asl20;
+        description = "Archival restoration tool for PostgreSQL";
+        mainProgram = "wal-g-pg";
+        maintainers = [ ];
+      };
+    }
+  );
+
+  # MySQL variant
+  wal-g-mysql = buildGoModule (
+    finalAttrs:
+    wal-g-common finalAttrs
+    // {
+      pname = "wal-g-mysql";
+      subPackages = [ "main/mysql" ];
+
+      ldflags = [
+        "-s"
+        "-w"
+        "-X github.com/wal-g/wal-g/cmd/mysql.walgVersion=${finalAttrs.version}"
+        "-X github.com/wal-g/wal-g/cmd/mysql.gitRevision=${finalAttrs.src.rev}"
+      ];
+
+      postInstall = ''
+        mv $out/bin/mysql $out/bin/wal-g-mysql
+      '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+        installShellCompletion --cmd wal-g-mysql \
+          --bash <($out/bin/wal-g-mysql completion bash) \
+          --zsh <($out/bin/wal-g-mysql completion zsh)
+      '';
+
+      meta = {
+        homepage = "https://github.com/wal-g/wal-g";
+        license = lib.licenses.asl20;
+        description = "Archival restoration tool for MySQL";
+        mainProgram = "wal-g-mysql";
+        maintainers = [ ];
+      };
+    }
+  );
+
+in
+if mysql then wal-g-mysql else wal-g-pg
diff --git a/pkgs/by-name/wa/wal-g/package.nix b/pkgs/by-name/wa/wal-g/package.nix
deleted file mode 100644
index 80fec1d8b4e3..000000000000
--- a/pkgs/by-name/wa/wal-g/package.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  brotli,
-  libsodium,
-  installShellFiles,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "wal-g";
-  version = "3.0.7";
-
-  src = fetchFromGitHub {
-    owner = "wal-g";
-    repo = "wal-g";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-kUn1pJEdGec+WIZivqVAhELoBTKOF4E07Ovn795DgIY=";
-  };
-
-  vendorHash = "sha256-TwYl3B/VS24clUv1ge/RroULIY/04xTxc11qPNGhnfs=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  buildInputs = [
-    brotli
-    libsodium
-  ];
-
-  subPackages = [ "main/pg" ];
-
-  tags = [
-    "brotli"
-    "libsodium"
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/wal-g/wal-g/cmd/pg.walgVersion=${finalAttrs.version}"
-    "-X github.com/wal-g/wal-g/cmd/pg.gitRevision=${finalAttrs.src.rev}"
-  ];
-
-  postInstall = ''
-    mv $out/bin/pg $out/bin/wal-g
-  ''
-  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd wal-g \
-      --bash <($out/bin/wal-g completion bash) \
-      --zsh <($out/bin/wal-g completion zsh)
-  '';
-
-  meta = {
-    homepage = "https://github.com/wal-g/wal-g";
-    license = lib.licenses.asl20;
-    description = "Archival restoration tool for PostgreSQL";
-    mainProgram = "wal-g";
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a239439481f6..f54ef7c87832 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10048,4 +10048,10 @@ with pkgs;
   };
 
   feishin-web = feishin.override { webVersion = true; };
+
+  # Main wal-g package (PostgreSQL) - aliased to wal-g-pg
+  wal-g = callPackage ../by-name/wa/wal-g-pg/package.nix { };
+
+  # MySQL variant
+  wal-g-mysql = callPackage ../by-name/wa/wal-g-pg/package.nix { mysql = true; };
 }
