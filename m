From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl5Packages.libapreq2: fix build
Date: Thu, 16 Apr 2026 08:32:05 +0000
Message-ID: <510528.patch.d8c135e42d7e@nixpkgs.nixlore.dev>
In-Reply-To: <510528@nixpkgs.nixlore.dev>
References: <510528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510528/commits/d8c135e42d7e37dbd91793c8e7ce649b3d11a6c5
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 66e94648bc2a..6dee1463295e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18634,9 +18634,12 @@ with self;
     preConfigure = ''
       # override broken prereq check
       substituteInPlace configure --replace "prereq_check=\"\$PERL \$PERL_OPTS build/version_check.pl\"" "prereq_check=\"echo\""
+      # Fix linker detection broken by exported LD (see nixpkgs#9f2a89f)
+      sed -i '1i export LD=${lib.getExe' stdenv.cc.bintools "${stdenv.cc.bintools.targetPrefix}ld"}' configure
     '';
     preBuild = ''
-      substituteInPlace apreq2-config --replace "dirname" "${pkgs.coreutils}/bin/dirname"
+      substituteInPlace apreq2-config --replace "dirname" "${pkgs.coreutils}/bin/dirname" \
+        --replace 'grep' '${pkgs.gnugrep}/bin/grep'
     '';
     installPhase = ''
       mkdir $out
