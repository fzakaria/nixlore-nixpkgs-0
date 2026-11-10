From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsMusl.nix: fix build
Date: Tue, 10 Nov 2026 22:26:57 +0000
Message-ID: <586437.patch.67f4032e5445@nixpkgs.nixlore.dev>
In-Reply-To: <586437@nixpkgs.nixlore.dev>
References: <586437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586437/commits/67f4032e544523d9af1a9312aea3e20ff34bc871
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b3ebd1069ea3132b7de8f42e148e58af17448c9e)
---
 .../package-management/nix/modular/src/libexpr/package.nix    | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/package-management/nix/modular/src/libexpr/package.nix b/pkgs/tools/package-management/nix/modular/src/libexpr/package.nix
index 965dffdf109e..2af58b0a241c 100644
--- a/pkgs/tools/package-management/nix/modular/src/libexpr/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libexpr/package.nix
@@ -38,6 +38,10 @@ mkMesonLibrary (finalAttrs: {
 
   workDir = ./.;
 
+  hardeningDisable = lib.optionals stdenv.hostPlatform.isMusl [
+    "fortify"
+  ];
+
   nativeBuildInputs = [
     bison
     flex
