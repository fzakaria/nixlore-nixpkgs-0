From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/55] mdadm: switch to `fetchgit` for releases
Date: Fri, 23 Jan 2026 12:06:11 +0000
Message-ID: <483049.patch.5da17f180194@nixpkgs.nixlore.dev>
In-Reply-To: <483049@nixpkgs.nixlore.dev>
References: <483049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483049/commits/5da17f180194734828c9b19c1d570d2c65037aa7
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`4.5` was tagged a while ago, but did not have a
release tarball in an usual place.
---
 pkgs/by-name/md/mdadm4/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdadm4/package.nix b/pkgs/by-name/md/mdadm4/package.nix
index c4e2ec5dbde1..d5cb54bc0766 100644
--- a/pkgs/by-name/md/mdadm4/package.nix
+++ b/pkgs/by-name/md/mdadm4/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   util-linux,
   coreutils,
+  fetchgit,
   fetchurl,
   groff,
   system-sendmail,
@@ -16,9 +17,10 @@ stdenv.mkDerivation rec {
   pname = "mdadm";
   version = "4.4";
 
-  src = fetchurl {
-    url = "mirror://kernel/linux/utils/raid/mdadm/mdadm-${version}.tar.xz";
-    sha256 = "sha256-m0iPNe0VPfmZJLX+Qe7TgOhRLejxihGGKMrN1oGx1XM=";
+  src = fetchgit {
+    url = "https://git.kernel.org/pub/scm/utils/mdadm/mdadm.git";
+    tag = "mdadm-${version}";
+    hash = "sha256-jGmc8fkJM0V9J7V7tQPXSF/WD0kzyEAloBAwaAFenS0=";
   };
 
   patches = [
