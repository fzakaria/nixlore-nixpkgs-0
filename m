From: "fleaz" <mail@felixbreidenstein.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scanbd: Include dbus files
Date: Sun, 09 Nov 2025 14:33:26 +0000
Message-ID: <460068.patch.ff9ec5190b80@nixpkgs.nixlore.dev>
In-Reply-To: <460068@nixpkgs.nixlore.dev>
References: <460068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460068/commits/ff9ec5190b8064d574fafa364bf0d466dc5efac4
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scanbd/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sc/scanbd/package.nix b/pkgs/by-name/sc/scanbd/package.nix
index b80f271d225c..26985474666f 100644
--- a/pkgs/by-name/sc/scanbd/package.nix
+++ b/pkgs/by-name/sc/scanbd/package.nix
@@ -40,6 +40,12 @@ stdenv.mkDerivation rec {
     "ac_cv_func_realloc_0_nonnull=yes"
   ];
 
+  postInstall = ''
+     mkdir -p $out/share/dbus-1/{system.d,system-services}
+     cp integration/scanbd_dbus.conf $out/share/dbus-1/system.d/scanbd.conf
+     cp integration/systemd/de.kmux.scanbd.server.service $out/share/dbus-1/system-services/
+    '';
+
   enableParallelBuilding = true;
 
   installFlags = [
