From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn-berry-fetchers: Allow impure env vars
Date: Thu, 21 May 2026 11:35:57 +0000
Message-ID: <522626.patch.255aa6d6620f@nixpkgs.nixlore.dev>
In-Reply-To: <522626@nixpkgs.nixlore.dev>
References: <522626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522626/commits/255aa6d6620f54b7e807ba0925e4d24419313eb6
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarn-berry/fetcher/fetch-yarn-berry-deps.nix | 2 ++
 pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix    | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/fetch-yarn-berry-deps.nix b/pkgs/by-name/ya/yarn-berry/fetcher/fetch-yarn-berry-deps.nix
index f54ba6291c82..66cc92ab8bec 100644
--- a/pkgs/by-name/ya/yarn-berry/fetcher/fetch-yarn-berry-deps.nix
+++ b/pkgs/by-name/ya/yarn-berry/fetcher/fetch-yarn-berry-deps.nix
@@ -47,6 +47,8 @@ stdenv.mkDerivation (
       cacert
     ];
 
+    impureEnvVars = lib.fetchers.proxyImpureEnvVars;
+
     buildPhase = ''
       runHook preBuild
 
diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
index 2ab308b5901c..6f11739cfc1d 100644
--- a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
+++ b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
@@ -28,6 +28,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env.YARN_ZIP_SUPPORTED_CACHE_VERSION = berryCacheVersion;
   env.LIBZIP_SYS_USE_PKG_CONFIG = 1;
 
+  impureEnvVars = lib.fetchers.proxyImpureEnvVars;
+
   nativeBuildInputs = [
     rustPlatform.bindgenHook
     pkg-config
