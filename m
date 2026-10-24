From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clamtk: use --replace-fail
Date: Sat, 24 Oct 2026 10:30:12 +0000
Message-ID: <578270.patch.617b0721fd5c@nixpkgs.nixlore.dev>
In-Reply-To: <578270@nixpkgs.nixlore.dev>
References: <578270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578270/commits/617b0721fd5ca2c3a6efc0c36841689022557443
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clamtk/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/cl/clamtk/package.nix b/pkgs/by-name/cl/clamtk/package.nix
index 760c0739c4cf..c9b3d6b39e46 100644
--- a/pkgs/by-name/cl/clamtk/package.nix
+++ b/pkgs/by-name/cl/clamtk/package.nix
@@ -50,17 +50,17 @@ perlPackages.buildPerlPackage rec {
   postPatch = ''
     # Set correct nix paths in perl scripts
     substituteInPlace lib/App.pm \
-      --replace /usr/bin/freshclam ${lib.getBin clamav}/bin/freshclam \
-      --replace /usr/bin/sigtool ${lib.getBin clamav}/bin/sigtool \
-      --replace /usr/bin/clamscan ${lib.getBin clamav}/bin/clamscan \
-      --replace /usr/bin/clamdscan ${lib.getBin clamav}/bin/clamdscan \
-      --replace /usr/share/pixmaps $out/share/pixmaps
+      --replace-fail /usr/bin/freshclam ${lib.getBin clamav}/bin/freshclam \
+      --replace-fail /usr/bin/sigtool ${lib.getBin clamav}/bin/sigtool \
+      --replace-fail /usr/bin/clamscan ${lib.getBin clamav}/bin/clamscan \
+      --replace-fail /usr/bin/clamdscan ${lib.getBin clamav}/bin/clamdscan \
+      --replace-fail /usr/share/pixmaps $out/share/pixmaps
 
     # We want to catch the crontab wrapper on NixOS and the
     # System crontab on non-NixOS so we don't give a full path.
     substituteInPlace lib/Schedule.pm \
-      --replace "( -e '/usr/bin/crontab' )" "(1)" \
-      --replace /usr/bin/crontab crontab
+      --replace-fail "( -e '/usr/bin/crontab' )" "(1)" \
+      --replace-fail /usr/bin/crontab crontab
   '';
 
   installPhase = ''
