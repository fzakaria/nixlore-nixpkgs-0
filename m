From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pmix: 5.0.10 -> 6.1.0
Date: Sat, 04 Apr 2026 22:55:08 +0000
Message-ID: <506779.patch.936f21e44c16@nixpkgs.nixlore.dev>
In-Reply-To: <506779@nixpkgs.nixlore.dev>
References: <506779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506779/commits/936f21e44c168a77ac8d691bf3b124c9f423e294
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pm/pmix/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pm/pmix/package.nix b/pkgs/by-name/pm/pmix/package.nix
index 8807343ee0e8..476ff708edc0 100644
--- a/pkgs/by-name/pm/pmix/package.nix
+++ b/pkgs/by-name/pm/pmix/package.nix
@@ -20,21 +20,23 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pmix";
-  version = "5.0.10";
+  version = "6.1.0";
 
   src = fetchFromGitHub {
     repo = "openpmix";
     owner = "openpmix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-i7DZCJeNwjcRYCp3t0GlKM1V1rU/ws22u5Ct/JZ5P1Q=";
+    hash = "sha256-wMVppqSXpQeBgkwna+jaU5kY03WHbGwMQQrouCyGROo=";
     fetchSubmodules = true;
   };
 
   outputs = [ "out" ] ++ lib.optionals stdenv.hostPlatform.isLinux [ "dev" ];
 
   postPatch = ''
-    patchShebangs ./autogen.pl
-    patchShebangs ./config
+    patchShebangs --build ./autogen.pl
+    patchShebangs --build ./config
+    patchShebangs --build ./contrib
+    patchShebangs --build ./src/util/convert-help.py
   '';
 
   nativeBuildInputs = [
