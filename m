From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libdvdnav: 6.1.1 -> 7.0.0
Date: Tue, 20 Oct 2026 00:52:48 +0000
Message-ID: <576174.patch.a9961aa889e8@nixpkgs.nixlore.dev>
In-Reply-To: <576174@nixpkgs.nixlore.dev>
References: <576174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576174/commits/a9961aa889e867480ac8008ef7cf4d7cd03cac89
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdvdnav/package.nix | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libdvdnav/package.nix b/pkgs/by-name/li/libdvdnav/package.nix
index ca7a7bbf0dfe..272e133f6d03 100644
--- a/pkgs/by-name/li/libdvdnav/package.nix
+++ b/pkgs/by-name/li/libdvdnav/package.nix
@@ -1,21 +1,33 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitLab,
+
   pkg-config,
+  meson,
+  ninja,
   libdvdread,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdvdnav";
-  version = "6.1.1";
+  version = "7.0.0";
+
 
-  src = fetchurl {
-    url = "https://get.videolan.org/libdvdnav/${finalAttrs.version}/libdvdnav-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-wZGnR1lH0yP/doDPksD7G+gjdwGIXzdlbGTQTpjRjUg=";
+  src = fetchFromGitLab {
+    domain = "code.videolan.org";
+    owner = "videolan";
+    repo = "libdvdnav";
+    tag = finalAttrs.version;
+    hash = "sha256-WuHgMsCEdIRJxvueixFQLMV4Q0gwh7p/KNKzHZZpLDM=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+  ];
+
   buildInputs = [ libdvdread ];
 
   meta = {
