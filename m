From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] etcd_3_4: remove
Date: Wed, 20 Aug 2025 18:31:16 +0000
Message-ID: <435349.patch.a3aee48c7917@nixpkgs.nixlore.dev>
In-Reply-To: <435349@nixpkgs.nixlore.dev>
References: <435349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435349/commits/a3aee48c7917ed72fc5db2f5d3c3fd598c43730a
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/etcd/3_4/default.nix | 46 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 pkgs/top-level/all-packages.nix   |  1 -
 3 files changed, 1 insertion(+), 47 deletions(-)
 delete mode 100644 pkgs/servers/etcd/3_4/default.nix

diff --git a/pkgs/servers/etcd/3_4/default.nix b/pkgs/servers/etcd/3_4/default.nix
deleted file mode 100644
index aa2e14127c0d..000000000000
--- a/pkgs/servers/etcd/3_4/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "etcd";
-  version = "3.4.37";
-
-  src = fetchFromGitHub {
-    owner = "etcd-io";
-    repo = "etcd";
-    rev = "v${version}";
-    hash = "sha256-PZ+8hlxSwayR1yvjHmStMDur9e1uc2s+YB8qdz+42mA=";
-  };
-
-  proxyVendor = true;
-  vendorHash = "sha256-VeB0A+freNwgETQMIokiOPWovGq1FANUexnzxVg2aRA=";
-
-  preBuild = ''
-    go mod tidy
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-    patchShebangs .
-    ./build
-    ./functional/build
-    runHook postBuild
-  '';
-
-  doCheck = false;
-
-  postInstall = ''
-    install -Dm755 bin/* bin/functional/cmd/* -t $out/bin
-  '';
-
-  meta = {
-    description = "Distributed reliable key-value store for the most critical data of a distributed system";
-    downloadPage = "https://github.com/etcd-io/etcd/";
-    license = lib.licenses.asl20;
-    homepage = "https://etcd.io/";
-    maintainers = with lib.maintainers; [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5cbd55605913..bf91c77495d2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -856,6 +856,7 @@ mapAliases {
 
   erlang_language_platform = throw "erlang_language_platform has been renamed erlang-language-platform"; # added 2025-04-04
   est-sfs = throw "'est-sfs' has been removed as it was unmaintained in Nixpkgs"; # Added 2025-05-18
+  etcd_3_4 = throw "'etcd_3_4' is deprecated and has been removed, use the latest etcd"; # Added 2025-09-17
   ethabi = throw "ethabi has been removed due to lack of maintainence upstream and no updates in Nixpkgs"; # Added 2024-07-16
   eww-wayland = lib.warnOnInstantiate "eww now can build for X11 and wayland simultaneously, so `eww-wayland` is deprecated, use the normal `eww` package instead." eww; # Added 2024-02-17
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cdfb419f5279..32a710b8f7b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9585,7 +9585,6 @@ with pkgs;
   };
 
   etcd = etcd_3_5;
-  etcd_3_4 = callPackage ../servers/etcd/3_4 { };
   etcd_3_5 = callPackage ../servers/etcd/3_5 { };
 
   prosody = callPackage ../servers/xmpp/prosody {
