From: "Tim Schumacher" <timschumi@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] silver-searcher-ng: run upstream tests
Date: Thu, 11 Jun 2026 23:18:20 +0000
Message-ID: <530882.patch.b2aade9cfd92@nixpkgs.nixlore.dev>
In-Reply-To: <530882@nixpkgs.nixlore.dev>
References: <530882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530882/commits/b2aade9cfd92fb4750e41f7d3f573407eab38cf1
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silver-searcher-ng/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/si/silver-searcher-ng/package.nix b/pkgs/by-name/si/silver-searcher-ng/package.nix
index 33885543ab23..ba71da4ed9a8 100644
--- a/pkgs/by-name/si/silver-searcher-ng/package.nix
+++ b/pkgs/by-name/si/silver-searcher-ng/package.nix
@@ -3,8 +3,10 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  git,
   pkg-config,
   pcre2,
+  python3Packages,
   zlib,
   xz,
 }:
@@ -30,12 +32,26 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     pkg-config
   ];
+
   buildInputs = [
     pcre2
     zlib
     xz
   ];
 
+  doCheck = true;
+  nativeCheckInputs = [
+    python3Packages.cram
+    git
+  ];
+  checkPhase = ''
+    runHook preCheck
+
+    make test
+
+    runHook postCheck
+  '';
+
   meta = {
     homepage = "https://github.com/silver-searcher/silver-searcher-ng";
     description = "Code-searching tool similar to ack, but faster";
