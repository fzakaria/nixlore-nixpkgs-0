From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perl5Packages.PerconaToolkit: enable strictDeps
Date: Thu, 22 Oct 2026 21:25:29 +0000
Message-ID: <577534.patch.3fc737e3b065@nixpkgs.nixlore.dev>
In-Reply-To: <577534@nixpkgs.nixlore.dev>
References: <577534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577534/commits/3fc737e3b06595a8a8e31bf71fd77b618d514416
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
