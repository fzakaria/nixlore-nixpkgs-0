From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] finit: 4.14 -> 4.15
Date: Fri, 19 Dec 2025 14:40:57 +0000
Message-ID: <472405.patch.5bd0b699f013@nixpkgs.nixlore.dev>
In-Reply-To: <472405@nixpkgs.nixlore.dev>
References: <472405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472405/commits/5bd0b699f013d9c113e19d9bfc825b91cd268f56
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/finit/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/finit/package.nix b/pkgs/by-name/fi/finit/package.nix
index a5cf42193cf3..bd4524377ab3 100644
--- a/pkgs/by-name/fi/finit/package.nix
+++ b/pkgs/by-name/fi/finit/package.nix
@@ -4,19 +4,20 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
+  libcap,
   libite,
   libuev,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "finit";
-  version = "4.14";
+  version = "4.15";
 
   src = fetchFromGitHub {
-    owner = "troglobit";
+    owner = "finit-project";
     repo = "finit";
     tag = finalAttrs.version;
-    hash = "sha256-v4QHc6pX50z4j4UBpw7J2k78Pqt7n503qiDRDWyrhOc=";
+    hash = "sha256-HZQHWJODWbMGH1m/P6teo0j9BDwWmKKHIa7YN0vA+c4=";
   };
 
   postPatch = ''
@@ -32,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    libcap
     libite
     libuev
   ];
