From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/31] ananicy: switch from replace to replace-fail
Date: Sun, 03 May 2026 15:22:45 +0000
Message-ID: <516135.patch.69af87a262e1@nixpkgs.nixlore.dev>
In-Reply-To: <516135@nixpkgs.nixlore.dev>
References: <516135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516135/commits/69af87a262e1eb5a6378f135a09d99640200e0e1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ananicy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/ananicy/package.nix b/pkgs/by-name/an/ananicy/package.nix
index cc23e78fa516..b61b59da1974 100644
--- a/pkgs/by-name/an/ananicy/package.nix
+++ b/pkgs/by-name/an/ananicy/package.nix
@@ -53,8 +53,8 @@ stdenv.mkDerivation {
       }
 
     substituteInPlace $out/lib/systemd/system/ananicy.service \
-      --replace "/sbin/sysctl" "${sysctl}/bin/sysctl" \
-      --replace "/usr/bin/ananicy" "$out/bin/ananicy"
+      --replace-fail "/sbin/sysctl" "${sysctl}/bin/sysctl" \
+      --replace-fail "/usr/bin/ananicy" "$out/bin/ananicy"
   '';
 
   meta = {
