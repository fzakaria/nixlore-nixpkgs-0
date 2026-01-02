From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] daemonize: fix build
Date: Fri, 02 Jan 2026 23:42:53 +0000
Message-ID: <476423.patch.b6bd9931288a@nixpkgs.nixlore.dev>
In-Reply-To: <476423@nixpkgs.nixlore.dev>
References: <476423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476423/commits/b6bd9931288af71ac49b9fac3d68971a0bfb4a45
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daemonize/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/da/daemonize/package.nix b/pkgs/by-name/da/daemonize/package.nix
index 7f6e2f82acdb..086c092e73f2 100644
--- a/pkgs/by-name/da/daemonize/package.nix
+++ b/pkgs/by-name/da/daemonize/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation rec {
@@ -15,6 +16,13 @@ stdenv.mkDerivation rec {
     sha256 = "1e6LZXf/lK7sB2CbXwOg7LOi0Q8IBQNAa4d7rX0Ej3A=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/bmc/daemonize/commit/eaf4746d47e171e7b8655690eb1e91fc216f2866.patch";
+      hash = "sha256-vXvC31Z/nPLIr9DOrgbrlDdkS/IQtv7/p8JbzkfkX0M=";
+    })
+  ];
+
   meta = {
     description = "Runs a command as a Unix daemon";
     homepage = "http://software.clapper.org/daemonize/";
