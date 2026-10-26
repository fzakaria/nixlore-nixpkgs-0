From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/41] perl5Packages.PerconaToolkit: enable strictDeps
Date: Mon, 26 Oct 2026 11:58:41 +0000
Message-ID: <579193.patch.905aefac9eef@nixpkgs.nixlore.dev>
In-Reply-To: <579193@nixpkgs.nixlore.dev>
References: <579193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579193/commits/905aefac9eef21afa5604d0a5573e26eeeaa02be
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/perl-modules/Percona-Toolkit/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/perl-modules/Percona-Toolkit/default.nix b/pkgs/development/perl-modules/Percona-Toolkit/default.nix
index ef109d2c2aab..02586b1be33a 100644
--- a/pkgs/development/perl-modules/Percona-Toolkit/default.nix
+++ b/pkgs/development/perl-modules/Percona-Toolkit/default.nix
@@ -41,16 +41,18 @@ buildPerlPackage {
 
   nativeBuildInputs = [
     git
+    go
   ];
 
   buildInputs = [
     DBDmysql
-    go
     DBI
     IOSocketSSL
     TermReadKey
   ];
 
+  strictDeps = true;
+
   postPatch = ''
     cp -r --reflink=auto ${goDeps} vendor
     chmod -R u+rw vendor
