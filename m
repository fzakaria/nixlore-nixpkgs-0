From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hamlib_3: fix build with swig 4.5
Date: Mon, 23 Nov 2026 09:09:22 +0000
Message-ID: <592032.patch.d5df966b5e3a@nixpkgs.nixlore.dev>
In-Reply-To: <592032@nixpkgs.nixlore.dev>
References: <592032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592032/commits/d5df966b5e3a8987bf479de295290d18d74507e7
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hamlib_3/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ha/hamlib_3/package.nix b/pkgs/by-name/ha/hamlib_3/package.nix
index 3837bd3d1375..82bf79d7557c 100644
--- a/pkgs/by-name/ha/hamlib_3/package.nix
+++ b/pkgs/by-name/ha/hamlib_3/package.nix
@@ -30,6 +30,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "10788mgrhbc57zpzakcxv5aqnr2819pcshml6fbh8zvnkja562y9";
   };
 
+  # https://github.com/Hamlib/Hamlib/pull/2173
+  # fixes py bindings with swig 4.5
+  # substituteInPlace because the hamlib 4.x patch does not cleanly apply on 3.3
+  postPatch = ''
+    substituteInPlace bindings/hamlib.swg \
+      --replace-fail 'PyInt_FromLong(' 'PyLong_FromLong('
+  '';
+
   strictDeps = true;
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [
