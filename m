From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stunnel: replace `systemd` with `systemdLibs`
Date: Fri, 21 Nov 2025 14:53:22 +0000
Message-ID: <463771.patch.6e0cca1bdd83@nixpkgs.nixlore.dev>
In-Reply-To: <463771@nixpkgs.nixlore.dev>
References: <463771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463771/commits/6e0cca1bdd83d36b348a76129d8634886c069581
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stunnel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stunnel/package.nix b/pkgs/by-name/st/stunnel/package.nix
index cc8fafd940c8..790922630cc4 100644
--- a/pkgs/by-name/st/stunnel/package.nix
+++ b/pkgs/by-name/st/stunnel/package.nix
@@ -4,8 +4,8 @@
   nixosTests,
   openssl,
   stdenv,
-  systemd,
-  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemdLibs,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   mimalloc,
   mimallocSupport ? false,
 }:
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
   ]
   ++ lib.optionals systemdSupport [
-    systemd
+    systemdLibs
   ]
   ++ lib.optionals mimallocSupport [
     mimalloc
