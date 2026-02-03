From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] chickenPackages_4.egg2nix: add suport for adding pname and version
Date: Tue, 03 Feb 2026 21:46:39 +0000
Message-ID: <486698.patch.ce630d5c2b74@nixpkgs.nixlore.dev>
In-Reply-To: <486698@nixpkgs.nixlore.dev>
References: <486698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486698/commits/ce630d5c2b74d635b54eb89004083b6f8e731884
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/4/egg2nix.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/chicken/4/egg2nix.nix b/pkgs/development/compilers/chicken/4/egg2nix.nix
index 41c2635ffd21..1acbb5c068fe 100644
--- a/pkgs/development/compilers/chicken/4/egg2nix.nix
+++ b/pkgs/development/compilers/chicken/4/egg2nix.nix
@@ -3,6 +3,7 @@
   eggDerivation,
   fetchFromGitHub,
   chickenEggs,
+  fetchpatch,
 }:
 
 # Note: This mostly reimplements the default.nix already contained in
@@ -19,6 +20,13 @@ eggDerivation rec {
     sha256 = "sha256-5ov2SWVyTUQ6NHnZNPRywd9e7oIxHlVWv4uWbsNaj/s=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/the-kenny/egg2nix/commit/7d20ed520b8fe4debeefc78271c8c836015f95dc.patch";
+      hash = "sha256-emMnxu6HnpcDWcO7rAe0VOy2ZPfPhqj5bQv9foOkjY0=";
+    })
+  ];
+
   buildInputs = with chickenEggs; [
     matchable
     http-client
