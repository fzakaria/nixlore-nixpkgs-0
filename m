From: "Hayden" <35399491+vindeckyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] presswork: expose systemd units at nixpkgs layout for services.printing.package
Date: Fri, 13 Nov 2026 04:17:34 +0000
Message-ID: <587503.patch.ff694160d650@nixpkgs.nixlore.dev>
In-Reply-To: <587503@nixpkgs.nixlore.dev>
References: <587503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587503/commits/ff694160d6508384805a62821122ce2d4ee2f93e
X-GitHub-Login: vindeckyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/presswork/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pr/presswork/package.nix b/pkgs/by-name/pr/presswork/package.nix
index 01973805cd95..160a45c0aaf8 100644
--- a/pkgs/by-name/pr/presswork/package.nix
+++ b/pkgs/by-name/pr/presswork/package.nix
@@ -28,6 +28,11 @@ rustPlatform.buildRustPackage rec {
     make install DESTDIR=$out PROFILE=release USER=lp GROUP=lp \
       SYSCONFDIR=/etc/cups SPOOLDIR=/var/spool/cups LOGDIR=/var/log/cups \
       CACHEDIR=/var/cache/cups RUNDIR=/run/cups
+
+    # The daemon installs units under usr/lib/systemd (FHS layout);
+    # nixpkgs' systemd.packages scan looks in $out/lib/systemd.
+    mkdir -p $out/lib
+    ln -s ../usr/lib/systemd $out/lib/systemd
   '';
 
   meta = with lib; {
