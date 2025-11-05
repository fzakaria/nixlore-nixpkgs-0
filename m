From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] or-tools: enable tests on aarch64-linux
Date: Wed, 05 Nov 2025 10:54:21 +0000
Message-ID: <458786.patch.f820afe58e73@nixpkgs.nixlore.dev>
In-Reply-To: <458786@nixpkgs.nixlore.dev>
References: <458786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458786/commits/f820afe58e7317aa8f06ab2303b30bbfe7df1839
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/google/or-tools/issues/4746 got fixed upstream,
apply the fix locally until part of a release.
---
 pkgs/by-name/or/or-tools/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
index c7a98e080546..d4a1b55aa7e8 100644
--- a/pkgs/by-name/or/or-tools/package.nix
+++ b/pkgs/by-name/or/or-tools/package.nix
@@ -117,6 +117,12 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/google/or-tools/commit/b5a2f8ac40dd4bfa4359c35570733171454ec72b.patch";
       hash = "sha256-h96zJkqTtwfBd+m7Lm9r/ks/n8uvY4iSPgxMZe8vtXI=";
     })
+    # Fix tests on aarch64-linux
+    # https://github.com/google/or-tools/issues/4746
+    (fetchpatch {
+      url = "https://github.com/google/or-tools/commit/8442c7b1c219b0c8d58ee96d266d81b7c3a19ad2.patch";
+      hash = "sha256-HrV9wU3PFMdb3feGt8i5UJNgHuitMRBF9cNrH5RRENQ=";
+    })
   ];
 
   # or-tools normally attempts to build Protobuf for the build platform when
@@ -213,9 +219,8 @@ stdenv.mkDerivation (finalAttrs: {
     python3.pkgs.virtualenv
   ];
 
-  # some tests fail on aarch64-linux and hang on darwin
-  # https://github.com/google/or-tools/issues/4746
-  doCheck = stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.isLinux;
+  # some tests hang on darwin
+  doCheck = stdenv.hostPlatform.isLinux;
 
   preCheck = ''
     export LD_LIBRARY_PATH=$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}$PWD/lib
