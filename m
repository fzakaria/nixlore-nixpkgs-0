From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ragnarwm: add updateScript
Date: Thu, 27 Nov 2025 07:47:56 +0000
Message-ID: <465525.patch.7e3320c4caeb@nixpkgs.nixlore.dev>
In-Reply-To: <465525@nixpkgs.nixlore.dev>
References: <465525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465525/commits/7e3320c4caeb095db69309143c41baa749e923de
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ragnarwm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ra/ragnarwm/package.nix b/pkgs/by-name/ra/ragnarwm/package.nix
index d177c112bdce..a7aff039b11e 100644
--- a/pkgs/by-name/ra/ragnarwm/package.nix
+++ b/pkgs/by-name/ra/ragnarwm/package.nix
@@ -10,6 +10,7 @@
   libXcomposite,
   conf ? null,
   nixosTests,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -59,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests.ragnarwm = nixosTests.ragnarwm;
     providedSessions = [ "ragnar" ];
+    updateScript = nix-update-script { };
   };
 
   meta = {
