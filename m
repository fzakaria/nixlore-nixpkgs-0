From: "V3RM1N" <mail@v3rm1n.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stoat-desktop: 1.2.0 -> 1.3.0
Date: Wed, 18 Feb 2026 19:34:11 +0000
Message-ID: <491847.patch.8b62d44e8715@nixpkgs.nixlore.dev>
In-Reply-To: <491847@nixpkgs.nixlore.dev>
References: <491847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491847/commits/8b62d44e8715eb3da645b82eda64f48ba2418d4e
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stoat-desktop/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/stoat-desktop/package.nix b/pkgs/by-name/st/stoat-desktop/package.nix
index 2d4a06437c51..fd798a974b68 100644
--- a/pkgs/by-name/st/stoat-desktop/package.nix
+++ b/pkgs/by-name/st/stoat-desktop/package.nix
@@ -20,20 +20,19 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "stoat-desktop";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "stoatchat";
     repo = "for-desktop";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-Q1FKQBxtlrGmdfx7gLd0aQx/5Pqd4atFdMykxK997Rw=";
+    hash = "sha256-vMXnBniA0wyoK7Pe13h/yHtf8ky59ts4VQb9k7KuUCE=";
   };
 
   postPatch = ''
     # Disable auto-updates
-    substituteInPlace src/main.ts \
-      --replace-fail "updateElectronApp();" ""
+    sed -i '/updateElectronApp([^)]*)/d' src/main.ts
   '';
 
   strictDeps = true;
