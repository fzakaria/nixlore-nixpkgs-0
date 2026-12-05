From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] judy: enable strictDeps, enable structuredAttrs
Date: Sat, 05 Dec 2026 15:43:54 +0000
Message-ID: <597981.patch.533082abbec5@nixpkgs.nixlore.dev>
In-Reply-To: <597981@nixpkgs.nixlore.dev>
References: <597981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597981/commits/533082abbec57ab1f081365aafb7bc3e5f16d5d7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/judy/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ju/judy/package.nix b/pkgs/by-name/ju/judy/package.nix
index a90bca0aa47e..0258be1fc102 100644
--- a/pkgs/by-name/ju/judy/package.nix
+++ b/pkgs/by-name/ju/judy/package.nix
@@ -17,6 +17,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ autoreconfHook ];
   depsBuildBuild = [ pkgsBuildBuild.stdenv.cc ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
   patches = [
     ./cross.patch
     ./no-struct-hack.patch
