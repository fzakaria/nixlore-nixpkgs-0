From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] perl5Packages.PerconaToolkit: enable structuredAttrs, use tag
Date: Thu, 22 Oct 2026 21:25:30 +0000
Message-ID: <577534.patch.46ce196ca166@nixpkgs.nixlore.dev>
In-Reply-To: <577534@nixpkgs.nixlore.dev>
References: <577534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577534/commits/46ce196ca166d631dbb7e35abe94bb689c844b69
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/perl-modules/Percona-Toolkit/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/perl-modules/Percona-Toolkit/default.nix b/pkgs/development/perl-modules/Percona-Toolkit/default.nix
index 02586b1be33a..d90662bab8f3 100644
--- a/pkgs/development/perl-modules/Percona-Toolkit/default.nix
+++ b/pkgs/development/perl-modules/Percona-Toolkit/default.nix
@@ -17,7 +17,7 @@ let
   src = fetchFromGitHub {
     owner = "percona";
     repo = "percona-toolkit";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-5mdRkdRSXhqdhJ0+pgQD18DS30WyvY2h6oImO4Fhljs=";
 
     # needed for build script
@@ -64,6 +64,8 @@ buildPerlPackage {
     export HOME=$TMPDIR
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Collection of advanced command-line tools to perform a variety of MySQL and system tasks";
     homepage = "https://www.percona.com/software/database-tools/percona-toolkit";
