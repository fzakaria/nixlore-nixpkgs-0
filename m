From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _389-ds-base: 3.3.0 -> 3.3.1
Date: Fri, 27 Nov 2026 13:27:27 +0000
Message-ID: <594093.patch.6be5a93121dc@nixpkgs.nixlore.dev>
In-Reply-To: <594093@nixpkgs.nixlore.dev>
References: <594093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594093/commits/6be5a93121dca1391ab235e94e048b98fd61d0b7
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_3/_389-ds-base/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/_3/_389-ds-base/package.nix b/pkgs/by-name/_3/_389-ds-base/package.nix
index 6ec39a3a6307..40316f3c5c76 100644
--- a/pkgs/by-name/_3/_389-ds-base/package.nix
+++ b/pkgs/by-name/_3/_389-ds-base/package.nix
@@ -42,7 +42,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "389-ds-base";
-  version = "3.3.0";
+  version = "3.3.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "389ds";
     repo = "389-ds-base";
     rev = "389-ds-base-${finalAttrs.version}";
-    hash = "sha256-N/+fTTgkqs25ToR/OH9BaBHxheVDZWR4RANFtC71rBg=";
+    hash = "sha256-Ml2bS0RfX35Hq/PFk0esFSbM77/hdXxecu51HlnqYKM=";
   };
 
   patches = [
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src cargoRoot;
     name = "389-ds-base-${finalAttrs.version}";
-    hash = "sha256-1qCH2Onb69Jcqqs3JfDJslavzMrHO6//OtYtDq2iCgY=";
+    hash = "sha256-qOVIJLQb4TyVLoLoXkzDfiB/zcyb4Z3m+HyvuNSZZO4=";
   };
 
   nativeBuildInputs = [
@@ -116,6 +116,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withSystemd [
     "--with-systemd"
     "--with-systemdsystemunitdir=${placeholder "out"}/etc/systemd/system"
+    "--with-sysctl-d=${placeholder "out"}/lib/sysctl.d"
+    "--with-sysusers-d=${placeholder "out"}/lib/sysuser.d"
   ]
   ++ lib.optionals withOpenldap [
     "--with-openldap"
