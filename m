From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pgformatter: enable tests
Date: Fri, 16 Jan 2026 15:13:08 +0000
Message-ID: <480724.patch.387262af3250@nixpkgs.nixlore.dev>
In-Reply-To: <480724@nixpkgs.nixlore.dev>
References: <480724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480724/commits/387262af32509db5382619ba1b27e481c54ea795
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgformatter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgformatter/package.nix b/pkgs/by-name/pg/pgformatter/package.nix
index a59669b78acb..06688871fb5a 100644
--- a/pkgs/by-name/pg/pgformatter/package.nix
+++ b/pkgs/by-name/pg/pgformatter/package.nix
@@ -34,9 +34,9 @@ perlPackages.buildPerlPackage rec {
       --replace-fail \
         "'INSTALLDIRS'  => \$INSTALLDIRS," \
         "'INSTALLDIRS'  => \$INSTALLDIRS, 'INSTALLVENDORLIB' => 'bin/lib', 'INSTALLVENDORBIN' => 'bin', 'INSTALLVENDORSCRIPT' => 'bin', 'INSTALLVENDORMAN1DIR' => 'share/man/man1', 'INSTALLVENDORMAN3DIR' => 'share/man/man3',"
-  '';
 
-  doCheck = false;
+    patchShebangs .
+  '';
 
   meta = {
     description = "PostgreSQL SQL syntax beautifier that can work as a console program or as a CGI";
