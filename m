From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minio-client: drop
Date: Sat, 28 Nov 2026 16:19:03 +0000
Message-ID: <594622.patch.e819742cd6e5@nixpkgs.nixlore.dev>
In-Reply-To: <594622@nixpkgs.nixlore.dev>
References: <594622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594622/commits/e819742cd6e5dba5b91840e3dee37411215f6c7d
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minio-client/package.nix | 47 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/mi/minio-client/package.nix

diff --git a/pkgs/by-name/mi/minio-client/package.nix b/pkgs/by-name/mi/minio-client/package.nix
deleted file mode 100644
index 85393499af43..000000000000
--- a/pkgs/by-name/mi/minio-client/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "minio-client";
-  version = "2025-08-13T08-35-41Z";
-
-  src = fetchFromGitHub {
-    owner = "minio";
-    repo = "mc";
-    rev = "RELEASE.${finalAttrs.version}";
-    hash = "sha256-X4SNccBm+Fr1wiiElDFCCXwcPc6xVTGx+xIBL2nsbnE=";
-  };
-
-  vendorHash = "sha256-0ERiUx114EyoooPIVMCjiDkPb4/D0ZC/YuG14+30NPw=";
-
-  subPackages = [ "." ];
-
-  patchPhase = ''
-    sed -i "s/Version.*/Version = \"${finalAttrs.version}\"/g" cmd/build-constants.go
-    sed -i "s/ReleaseTag.*/ReleaseTag = \"RELEASE.${finalAttrs.version}\"/g" cmd/build-constants.go
-    sed -i "s/CommitID.*/CommitID = \"${finalAttrs.src.rev}\"/g" cmd/build-constants.go
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/mc --version | grep ${finalAttrs.version} > /dev/null
-  '';
-
-  meta = {
-    homepage = "https://github.com/minio/mc";
-    description = "Replacement for ls, cp, mkdir, diff and rsync commands for filesystems and object storage";
-    maintainers = with lib.maintainers; [
-      bachp
-      ryan4yin
-    ];
-    mainProgram = "mc";
-    license = lib.licenses.asl20;
-    knownVulnerabilities = [
-      "minio-client has been abandoned by upstream and security issues won't be fixed. Users should migrate to alternatives such as awscli2 or rclone."
-    ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ff461299e2a4..6e5a0fa6766e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1864,6 +1864,7 @@ mapAliases {
   minetestserver = throw "'minetestserver' has been renamed to/replaced by 'luanti-server'"; # Converted to throw 2025-10-27
   miniHttpd = mini-httpd; # Added 2026-02-08
   minio = throw "'minio' has been removed since it was abandoned upstream. Use alternatives such as Garage, SeaweedFS, or Ceph. S3-compatible clients such as rclone can be used to move data."; # Added 2026-10-11
+  minio-client = throw "`minio-client` has been removed as it was abandoned by upstream and security issues won't be fixed. Users should migrate to alternatives such as awscli2 or rclone."; # Added 2026-11-28
   minio_legacy_fs = throw "'minio_legacy_fs' has been removed. Users should migrate to alternatives such as Garage, SeaweedFS, or Ceph. S3-compatible clients such as rclone can be used to move data."; # Added 2026-02-02
   minizincide = warnAlias "'minizincide' has been renamed to 'minizinc-ide'" minizinc-ide; # Added 2026-01-03
   minizip2 = throw "'minizip2' has been renamed to/replaced by 'minizip-ng'"; # Converted to throw 2025-10-27
