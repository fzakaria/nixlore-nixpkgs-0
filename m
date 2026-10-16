From: "HHR2020" <76608828+HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linyaps-box: 2.2.1 -> 2.3.5
Date: Fri, 16 Oct 2026 14:03:29 +0000
Message-ID: <574854.patch.89151d04e2ee@nixpkgs.nixlore.dev>
In-Reply-To: <574854@nixpkgs.nixlore.dev>
References: <574854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574854/commits/89151d04e2eec38f978b7be4236772c80367f5d7
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linyaps-box/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linyaps-box/package.nix b/pkgs/by-name/li/linyaps-box/package.nix
index 2bda17485993..246c34f65c62 100644
--- a/pkgs/by-name/li/linyaps-box/package.nix
+++ b/pkgs/by-name/li/linyaps-box/package.nix
@@ -9,17 +9,18 @@
   libcap,
   libseccomp,
   nlohmann_json,
+  systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "linyaps-box";
-  version = "2.2.1";
+  version = "2.3.5";
 
   src = fetchFromGitHub {
     owner = "OpenAtom-Linyaps";
     repo = "linyaps-box";
     rev = finalAttrs.version;
-    hash = "sha256-KULNPztaDeO6Dih98KcnawMz2rDjQd6AYT9FgAADhIg=";
+    hash = "sha256-UqTgunWXBg4Qgk3qLDTZxfr95HeZ+D27cE0xuXoX1xg=";
   };
 
   nativeBuildInputs = [
@@ -33,10 +34,12 @@ stdenv.mkDerivation (finalAttrs: {
     libcap
     libseccomp
     nlohmann_json
+    systemdLibs
   ];
 
   cmakeFlags = [
     (lib.cmakeBool "linyaps-box_ENABLE_SECCOMP" true)
+    (lib.cmakeBool "linyaps-box_OFFLINE_BUILD" true)
   ];
 
   meta = {
