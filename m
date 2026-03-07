From: =?utf-8?b?4Y6g4Y6hLiDQhc+1cmfPtSDRtGljdG9y?= <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] wal-g: deduplicate database variant definitions
Date: Sat, 07 Mar 2026 01:21:05 +0000
Message-ID: <497414.patch.c0a5becb87dd@nixpkgs.nixlore.dev>
In-Reply-To: <497414@nixpkgs.nixlore.dev>
References: <497414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497414/commits/c0a5becb87dd26663d43406cff4a539ccd3e1457
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build PostgreSQL and MySQL through one parameterized derivation, expose the MySQL package via an override, and keep wal-g as the PostgreSQL alias.

Assisted-by: AI Special Model IT-ZONE/Abracadabra version 0.0.00000001
---
 pkgs/by-name/wa/wal-g-pg/package.nix | 170 ++++++++++-----------------
 pkgs/top-level/all-packages.nix      |   9 +-
 2 files changed, 67 insertions(+), 112 deletions(-)

diff --git a/pkgs/by-name/wa/wal-g-pg/package.nix b/pkgs/by-name/wa/wal-g-pg/package.nix
index f94cd25b7513..8bf5719a8bda 100644
--- a/pkgs/by-name/wa/wal-g-pg/package.nix
+++ b/pkgs/by-name/wa/wal-g-pg/package.nix
@@ -7,114 +7,72 @@
   libsodium,
   installShellFiles,
 
-  # Build the MySQL variant instead of the PostgreSQL one
-  mysql ? false,
+  # Database variant to build, either "pg" or "mysql"
+  variant ? "pg",
 }:
 
 let
-  # Attributes shared by all wal-g variants
-  wal-g-common = finalAttrs: {
-    version = "3.0.9";
-
-    src = fetchFromGitHub {
-      owner = "wal-g";
-      repo = "wal-g";
-      rev = "v${finalAttrs.version}";
-      sha256 = "sha256-QTPgJuCuLxlBqa2QAhV91qX4XTQHIvzAQDntchGpxrQ=";
-    };
-
-    vendorHash = "sha256-Emk6H+nd22/hE/BXwchtz1xD35KztJ8yBeE28jqzTMA=";
-
-    nativeBuildInputs = [ installShellFiles ];
-
-    buildInputs = [
-      brotli
-      libsodium
-    ];
-
-    tags = [
-      "brotli"
-      "libsodium"
-    ];
-
-    # wal-g uses the encoding/json/v2 package, which is still gated behind a
-    # Go build experiment.
-    env.GOEXPERIMENT = "jsonv2";
-  };
-
-  # PostgreSQL variant (default)
-  wal-g-pg = buildGoModule (
-    finalAttrs:
-    wal-g-common finalAttrs
-    // {
-      pname = "wal-g-pg";
-
-      __structuredAttrs = true;
-
-      subPackages = [ "main/pg" ];
-
-      ldflags = [
-        "-s"
-        "-w"
-        "-X github.com/wal-g/wal-g/cmd/pg.walgVersion=${finalAttrs.version}"
-        "-X github.com/wal-g/wal-g/cmd/pg.gitRevision=${finalAttrs.src.rev}"
-      ];
-
-      postInstall = ''
-        mv $out/bin/pg $out/bin/wal-g-pg
-        ${lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-          installShellCompletion --cmd wal-g-pg \
-            --bash <($out/bin/wal-g-pg completion bash) \
-            --zsh <($out/bin/wal-g-pg completion zsh)
-        ''}
-      '';
-
-      meta = {
-        homepage = "https://github.com/wal-g/wal-g";
-        license = lib.licenses.asl20;
-        description = "Archival restoration tool for PostgreSQL";
-        mainProgram = "wal-g-pg";
-        maintainers = [ ];
-      };
-    }
-  );
-
-  # MySQL variant
-  wal-g-mysql = buildGoModule (
-    finalAttrs:
-    wal-g-common finalAttrs
-    // {
-      pname = "wal-g-mysql";
-
-      __structuredAttrs = true;
-
-      subPackages = [ "main/mysql" ];
-
-      ldflags = [
-        "-s"
-        "-w"
-        "-X github.com/wal-g/wal-g/cmd/mysql.walgVersion=${finalAttrs.version}"
-        "-X github.com/wal-g/wal-g/cmd/mysql.gitRevision=${finalAttrs.src.rev}"
-      ];
-
-      postInstall = ''
-        mv $out/bin/mysql $out/bin/wal-g-mysql
-        ${lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-          installShellCompletion --cmd wal-g-mysql \
-            --bash <($out/bin/wal-g-mysql completion bash) \
-            --zsh <($out/bin/wal-g-mysql completion zsh)
-        ''}
-      '';
-
-      meta = {
-        homepage = "https://github.com/wal-g/wal-g";
-        license = lib.licenses.asl20;
-        description = "Archival restoration tool for MySQL";
-        mainProgram = "wal-g-mysql";
-        maintainers = [ ];
-      };
+  database =
+    {
+      pg = "PostgreSQL";
+      mysql = "MySQL";
     }
-  );
-
+    .${variant};
 in
-if mysql then wal-g-mysql else wal-g-pg
+buildGoModule (finalAttrs: {
+  pname = "wal-g-${variant}";
+  version = "3.0.9";
+
+  src = fetchFromGitHub {
+    owner = "wal-g";
+    repo = "wal-g";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-QTPgJuCuLxlBqa2QAhV91qX4XTQHIvzAQDntchGpxrQ=";
+  };
+
+  vendorHash = "sha256-Emk6H+nd22/hE/BXwchtz1xD35KztJ8yBeE28jqzTMA=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  buildInputs = [
+    brotli
+    libsodium
+  ];
+
+  tags = [
+    "brotli"
+    "libsodium"
+  ];
+
+  # wal-g uses the encoding/json/v2 package, which is still gated behind a
+  # Go build experiment.
+  env.GOEXPERIMENT = "jsonv2";
+
+  __structuredAttrs = true;
+
+  subPackages = [ "main/${variant}" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/wal-g/wal-g/cmd/${variant}.walgVersion=${finalAttrs.version}"
+    "-X github.com/wal-g/wal-g/cmd/${variant}.gitRevision=${finalAttrs.src.rev}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/${variant} $out/bin/${finalAttrs.pname}
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd ${finalAttrs.pname} \
+      --bash <($out/bin/${finalAttrs.pname} completion bash) \
+      --zsh <($out/bin/${finalAttrs.pname} completion zsh)
+  '';
+
+  meta = {
+    homepage = "https://github.com/wal-g/wal-g";
+    license = lib.licenses.asl20;
+    description = "Archival restoration tool for ${database}";
+    mainProgram = finalAttrs.pname;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f54ef7c87832..044ef0be67d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1036,6 +1036,9 @@ with pkgs;
 
   waydroid-nftables = waydroid.override { withNftables = true; };
 
+  wal-g = wal-g-pg;
+  wal-g-mysql = wal-g-pg.override { variant = "mysql"; };
+
   winbox = winbox4;
 
   bump2version = with python3Packages; toPythonApplication bump2version;
@@ -10048,10 +10051,4 @@ with pkgs;
   };
 
   feishin-web = feishin.override { webVersion = true; };
-
-  # Main wal-g package (PostgreSQL) - aliased to wal-g-pg
-  wal-g = callPackage ../by-name/wa/wal-g-pg/package.nix { };
-
-  # MySQL variant
-  wal-g-mysql = callPackage ../by-name/wa/wal-g-pg/package.nix { mysql = true; };
 }
