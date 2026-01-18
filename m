From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fetchs3: use awscli2
Date: Sun, 18 Jan 2026 22:48:05 +0000
Message-ID: <481457.patch.f6b79966978d@nixpkgs.nixlore.dev>
In-Reply-To: <481457@nixpkgs.nixlore.dev>
References: <481457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481457/commits/f6b79966978d95c424f52d6551a2699a7c0fca1f
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchs3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchs3/default.nix b/pkgs/build-support/fetchs3/default.nix
index 5bebbb4f1e88..bf4d6cbbe49c 100644
--- a/pkgs/build-support/fetchs3/default.nix
+++ b/pkgs/build-support/fetchs3/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   runCommand,
-  awscli,
+  awscli2,
 }:
 lib.fetchers.withNormalizedHash { } (
   {
@@ -33,7 +33,7 @@ lib.fetchers.withNormalizedHash { } (
   runCommand name
     (
       {
-        nativeBuildInputs = [ awscli ];
+        nativeBuildInputs = [ awscli2 ];
 
         inherit outputHash outputHashAlgo;
         outputHashMode = if recursiveHash then "recursive" else "flat";
