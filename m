From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ink: fix build with gcc15
Date: Wed, 06 May 2026 08:25:48 +0000
Message-ID: <517223.patch.52e5e8c4883c@nixpkgs.nixlore.dev>
In-Reply-To: <517223@nixpkgs.nixlore.dev>
References: <517223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517223/commits/52e5e8c4883c054fe24218b0b684cebdd7cfdee4
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/ink/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/in/ink/package.nix b/pkgs/by-name/in/ink/package.nix
index 502c5b4b208c..f986dc11295e 100644
--- a/pkgs/by-name/in/ink/package.nix
+++ b/pkgs/by-name/in/ink/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchDebianPatch,
   libinklevel,
 }:
 
@@ -14,6 +15,16 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "1fk0b8vic04a3i3vmq73hbk7mzbi57s8ks6ighn3mvr6m2v8yc9d";
   };
 
+  patches = [
+    (fetchDebianPatch {
+      pname = "ink";
+      version = "0.5.3";
+      debianRevision = "7";
+      patch = "gcc15.patch";
+      hash = "sha256-2Qn8jDAY/ub8MEiG68J7nEnz9GQ/8ScF9nweTkuCibQ=";
+    })
+  ];
+
   buildInputs = [
     libinklevel
   ];
