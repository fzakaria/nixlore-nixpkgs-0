From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exfatprogs: 1.3.2 -> 1.4.2
Date: Sun, 07 Jun 2026 17:51:19 +0000
Message-ID: <529210.patch.cc8d9aa38405@nixpkgs.nixlore.dev>
In-Reply-To: <529210@nixpkgs.nixlore.dev>
References: <529210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529210/commits/cc8d9aa3840511d97a5b71c9c89fa9e887e4cf2f
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exfatprogs/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ex/exfatprogs/package.nix b/pkgs/by-name/ex/exfatprogs/package.nix
index b8a13a4e687b..16d83bebb7ba 100644
--- a/pkgs/by-name/ex/exfatprogs/package.nix
+++ b/pkgs/by-name/ex/exfatprogs/package.nix
@@ -5,17 +5,18 @@
   pkg-config,
   autoreconfHook,
   file,
+  util-linux,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "exfatprogs";
-  version = "1.3.2";
+  version = "1.4.2";
 
   src = fetchFromGitHub {
     owner = "exfatprogs";
     repo = "exfatprogs";
-    rev = finalAttrs.version;
-    sha256 = "sha256-eXJg4mMYydOpYVgOup7WJze0qx6RVkia0xSZOlG+IOQ=";
+    tag = finalAttrs.version;
+    hash = "sha256-c1tdSX/xpZw56B7LPWwvKI7U6xk55lDc7D0k5FI7zwQ";
   };
 
   nativeBuildInputs = [
@@ -24,6 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
     file
   ];
 
+  buildInputs = [
+    util-linux
+  ];
+
   outputs = [
     "out"
     "man"
