From: "MulpinKR" <derkaca751@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos-cleanup: add strictDeps, structuredAttrs, githubId
Date: Fri, 07 Aug 2026 17:10:06 +0000
Message-ID: <550243.patch.daaa2c910bfb@nixpkgs.nixlore.dev>
In-Reply-To: <550243@nixpkgs.nixlore.dev>
References: <550243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550243/commits/daaa2c910bfbe866e4cacf474c3fe5f748c811c0
X-GitHub-Login: MulpinKR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-cleanup/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-cleanup/package.nix b/pkgs/by-name/ni/nixos-cleanup/package.nix
index 99f915fddabf..2217b3ed1f61 100644
--- a/pkgs/by-name/ni/nixos-cleanup/package.nix
+++ b/pkgs/by-name/ni/nixos-cleanup/package.nix
@@ -21,6 +21,10 @@ stdenv.mkDerivation {
   dontUnpack = true;
   dontBuild = true;
 
+  __structuredAttrs = true;
+  strictDeps = true;
+  nativeBuildInputs = [ python3 ];
+
   installPhase = ''
     runHook preInstall
     install -D -m755 "$src" "$out/bin/nixos-cleanup"
@@ -38,6 +42,7 @@ stdenv.mkDerivation {
       {
         name = "MulpinKR";
         email = "derkaca751@gmail.com";
+        githubId = 102258404;
       }
     ];
     mainProgram = "nixos-cleanup";
