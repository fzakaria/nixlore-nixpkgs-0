From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xinit: make --with-xserver path configurable
Date: Tue, 23 Jun 2026 00:06:06 +0000
Message-ID: <534421.patch.807cc2779258@nixpkgs.nixlore.dev>
In-Reply-To: <534421@nixpkgs.nixlore.dev>
References: <534421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534421/commits/807cc2779258a3d13be127f085bab97285603580
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xinit/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xi/xinit/package.nix b/pkgs/by-name/xi/xinit/package.nix
index af3c4a7ccdb3..4e191c5328d2 100644
--- a/pkgs/by-name/xi/xinit/package.nix
+++ b/pkgs/by-name/xi/xinit/package.nix
@@ -12,6 +12,9 @@
   xauth,
   xorg-server,
   nix-update-script,
+
+  # path to the X server binary to use - override for setuid, for example: "/run/wrappers/bin/X"
+  xserverPath ? "${xorg-server.out}/bin/X",
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xinit";
@@ -53,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   configureFlags = [
-    "--with-xserver=${xorg-server.out}/bin/X"
+    "--with-xserver=${xserverPath}"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "--with-launchd=yes"
