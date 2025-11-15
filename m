From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] signalbackup-tools: remove obsolete darwinMinVersionHook
Date: Sat, 15 Nov 2025 19:34:25 +0000
Message-ID: <462019.patch.bac809ae320a@nixpkgs.nixlore.dev>
In-Reply-To: <462019@nixpkgs.nixlore.dev>
References: <462019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462019/commits/bac809ae320af59db1658ed2017fd59275461f35
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signalbackup-tools/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/si/signalbackup-tools/package.nix b/pkgs/by-name/si/signalbackup-tools/package.nix
index b13e12a2bc19..899aa356672b 100644
--- a/pkgs/by-name/si/signalbackup-tools/package.nix
+++ b/pkgs/by-name/si/signalbackup-tools/package.nix
@@ -6,7 +6,6 @@
   cmake,
   pkg-config,
 
-  darwinMinVersionHook,
   dbus,
   openssl,
   sqlite,
@@ -34,9 +33,6 @@ stdenv.mkDerivation rec {
     openssl
     sqlite
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    (darwinMinVersionHook "13.3")
-  ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     dbus
   ];
