From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] automaticcomponenttoolkit: use `writableTmpDirAsHomeHook`
Date: Wed, 17 Sep 2025 23:43:06 +0000
Message-ID: <443903.patch.a17caeaeb063@nixpkgs.nixlore.dev>
In-Reply-To: <443903@nixpkgs.nixlore.dev>
References: <443903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443903/commits/a17caeaeb063bc6293c56b050e9f539a9251bbeb
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/automaticcomponenttoolkit/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/automaticcomponenttoolkit/package.nix b/pkgs/by-name/au/automaticcomponenttoolkit/package.nix
index ab3dd790aa06..61471dcd6d79 100644
--- a/pkgs/by-name/au/automaticcomponenttoolkit/package.nix
+++ b/pkgs/by-name/au/automaticcomponenttoolkit/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitHub,
   go,
+  writableTmpDirAsHomeHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -16,11 +17,13 @@ stdenv.mkDerivation rec {
     sha256 = "1r0sbw82cf9dbcj3vgnbd4sc1lklzvijic2z5wgkvs21azcm0yzh";
   };
 
-  nativeBuildInputs = [ go ];
+  nativeBuildInputs = [
+    go
+    writableTmpDirAsHomeHook
+  ];
 
   buildPhase = ''
     cd Source
-    export HOME=/tmp
     go build -o act *.go
   '';
 
