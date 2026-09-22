From: "alliumm" <33610620+alliumm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lms: pin boost to 1.90
Date: Tue, 22 Sep 2026 19:34:53 +0000
Message-ID: <565984.patch.7e73ac2afdd9@nixpkgs.nixlore.dev>
In-Reply-To: <565984@nixpkgs.nixlore.dev>
References: <565984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565984/commits/7e73ac2afdd9c7c07349e1aecd44755c752fab23
X-GitHub-Login: alliumm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

avoids a segfault with boost 1.91
---
 pkgs/by-name/lm/lms/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lm/lms/package.nix b/pkgs/by-name/lm/lms/package.nix
index 322d11f5457c..f765cb1072c5 100644
--- a/pkgs/by-name/lm/lms/package.nix
+++ b/pkgs/by-name/lm/lms/package.nix
@@ -5,7 +5,7 @@
   cmake,
   pkg-config,
   gtest,
-  boost,
+  boost190,
   wt,
   taglib,
   libconfig,
@@ -20,6 +20,9 @@
   onnxruntime,
 }:
 
+let
+  boost = boost190;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lms";
   version = "3.80.0";
