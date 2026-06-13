From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] acme-redirect: fix systemd paths
Date: Sat, 13 Jun 2026 04:40:17 +0000
Message-ID: <531236.patch.d69cf93ab4b9@nixpkgs.nixlore.dev>
In-Reply-To: <531236@nixpkgs.nixlore.dev>
References: <531236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531236/commits/d69cf93ab4b977724fb600cb7cf6118cb9831a4e
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acme-redirect/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ac/acme-redirect/package.nix b/pkgs/by-name/ac/acme-redirect/package.nix
index 749d88aa181a..405e4be1b3c6 100644
--- a/pkgs/by-name/ac/acme-redirect/package.nix
+++ b/pkgs/by-name/ac/acme-redirect/package.nix
@@ -36,15 +36,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installManPage acme-redirect.1 acme-redirect.d.5 acme-redirect.conf.5
     popd
 
+    # see nixos option systemd.packages
+    systemdUnitsTarget=$out/lib/systemd/system
+
+    # see nixos option systemd.tmpfiles.packages
+    systemdTmpfilesTarget=$out/lib/tmpfiles.d
+
+    # no nixos option systemd.sysusers.packages exists yet
+    systemdSysusersTarget=$out/lib/sysusers.d
+
     pushd contrib/systemd
-    install -Dm644 -t $out/usr/lib/systemd/system acme-redirect.service acme-redirect-renew.service acme-redirect-renew.timer
-    pushd $out/usr/lib/systemd/system
+    install -Dm644 -t  $systemdUnitsTarget acme-redirect.service acme-redirect-renew.service acme-redirect-renew.timer
+    pushd $systemdUnitsTarget
     substituteInPlace  acme-redirect.service acme-redirect-renew.service \
       --replace-fail '/usr/bin/acme-redirect' $out/bin/acme-redirect
     popd
 
-    install -Dm644 acme-redirect.sysusers $out/usr/lib/sysusers.d/acme-redirect.conf
-    install -Dm644 acme-redirect.tmpfiles $out/usr/lib/tmpfiles.d/acme-redirect.conf
+    install -Dm644 acme-redirect.sysusers $systemdSysusersTarget/acme-redirect.conf
+    install -Dm644 acme-redirect.tmpfiles $systemdTmpfilesTarget/acme-redirect.conf
     popd
   '';
 
