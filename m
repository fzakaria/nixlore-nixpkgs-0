From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] unixodbc: 2.3.12 -> 2.3.14
Date: Sun, 19 Apr 2026 19:34:08 +0000
Message-ID: <511530.patch.3be36c778a0e@nixpkgs.nixlore.dev>
In-Reply-To: <511530@nixpkgs.nixlore.dev>
References: <511530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511530/commits/3be36c778a0e42879a6a04cffe3e52c146d60df5
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/lurcher/unixODBC/releases/tag/v2.3.14

diff: https://github.com/lurcher/unixODBC/compare/2.3.12...v2.3.14
---
 pkgs/by-name/un/unixodbc/package.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/un/unixodbc/package.nix b/pkgs/by-name/un/unixodbc/package.nix
index 3a1c4f6bc93c..19033127316f 100644
--- a/pkgs/by-name/un/unixodbc/package.nix
+++ b/pkgs/by-name/un/unixodbc/package.nix
@@ -1,22 +1,25 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  autoreconfHook,
+  fetchFromGitHub,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unixodbc";
-  version = "2.3.12";
+  version = "2.3.14";
 
-  # TODO: build from source https://github.com/lurcher/unixODBC
-  src = fetchurl {
-    urls = [
-      "ftp://ftp.unixodbc.org/pub/unixODBC/unixODBC-${finalAttrs.version}.tar.gz"
-      "https://www.unixodbc.org/unixODBC-${finalAttrs.version}.tar.gz"
-    ];
-    sha256 = "sha256-8hBQFEXOIb9ge6Ue+MEl4Q4i3/3/7Dd2RkYt9fAZFew=";
+  src = fetchFromGitHub {
+    owner = "lurcher";
+    repo = "unixODBC";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2WhUnpiNTtsoOJ4rvdxaadcW1ROWfdoSVA8Crj8rpo8=";
   };
 
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
   configureFlags = [
     "--disable-gui"
     "--sysconfdir=/etc"
