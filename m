From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waitron: drop
Date: Thu, 02 Oct 2025 01:05:37 +0000
Message-ID: <447867.patch.4d0d5923df6d@nixpkgs.nixlore.dev>
In-Reply-To: <447867@nixpkgs.nixlore.dev>
References: <447867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447867/commits/4d0d5923df6d7379846488b9f93635c65af6cc6d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been marked broken for at least a full release cycle.

Dropping per RFC 180.
---
 pkgs/by-name/wa/waitron/package.nix           | 40 -------------------
 .../wa/waitron/staticfiles-directory.patch    | 13 ------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 53 deletions(-)
 delete mode 100644 pkgs/by-name/wa/waitron/package.nix
 delete mode 100644 pkgs/by-name/wa/waitron/staticfiles-directory.patch

diff --git a/pkgs/by-name/wa/waitron/package.nix b/pkgs/by-name/wa/waitron/package.nix
deleted file mode 100644
index c72a117c772c..000000000000
--- a/pkgs/by-name/wa/waitron/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "waitron";
-  version = "unstable-2020-08-04";
-  rev = "2315857d94e3d1a1e79ac48f8f6a68d59d0ce300";
-
-  src = fetchFromGitHub {
-    owner = "ns1";
-    repo = "waitron";
-    inherit rev;
-    sha256 = "sha256-ZkGhEOckIOYGb6Yjr4I4e9cjAHDfksRwHW+zgOMZ/FE=";
-  };
-
-  vendorHash = null;
-
-  subPackages = [ "." ];
-
-  patches = [
-    ./staticfiles-directory.patch
-  ];
-
-  meta = with lib; {
-    description = "Tool to manage network booting of machines";
-    longDescription = ''
-      Waitron is used to build machines (primarily bare-metal, but anything that
-      understands PXE booting will work) based on definitions from any number of
-      specified inventory sources.
-    '';
-    homepage = "https://github.com/ns1/waitron";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ guibert ];
-    platforms = platforms.linux;
-    broken = true; # vendor isn't reproducible with go > 1.17: nix-build -A $name.goModules --check
-  };
-}
diff --git a/pkgs/by-name/wa/waitron/staticfiles-directory.patch b/pkgs/by-name/wa/waitron/staticfiles-directory.patch
deleted file mode 100644
index b1096487fac1..000000000000
--- a/pkgs/by-name/wa/waitron/staticfiles-directory.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/main.go b/main.go
-index 4046911..a126bae 100644
---- a/main.go
-+++ b/main.go
-@@ -411,7 +411,7 @@ func main() {
- 
- 	if configuration.StaticFilesPath != "" {
- 		fs := http.FileServer(http.Dir(configuration.StaticFilesPath))
--		r.Handler("GET", "/files/:filename", http.StripPrefix("/files/", fs))
-+		r.Handler("GET", "/files/*filepath", http.StripPrefix("/files/", fs))
- 		log.Println("Serving static files from " + configuration.StaticFilesPath)
- 	}
- 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1911c58b7e7c..d36c09c1006a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2653,6 +2653,7 @@ mapAliases {
 
   ### W ###
   w_scan = throw "'w_scan' has been removed due to lack of upstream maintenance"; # Added 2025-08-29
+  waitron = throw "'waitron' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
   wakatime = wakatime-cli; # 2024-05-30
   wavm = throw "wavm has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
   wal_e = throw "wal_e was removed as it is unmaintained upstream and depends on the removed boto package; upstream recommends using wal-g or pgbackrest"; # Added 2024-09-22
