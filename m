From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] sigtool: add updateScript
Date: Tue, 10 Nov 2026 21:38:55 +0000
Message-ID: <586420.patch.1ef6c7810f46@nixpkgs.nixlore.dev>
In-Reply-To: <586420@nixpkgs.nixlore.dev>
References: <586420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586420/commits/1ef6c7810f461c2da286a7124e4bbe10a8299800
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/by-name/si/sigtool/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/darwin/by-name/si/sigtool/package.nix b/pkgs/os-specific/darwin/by-name/si/sigtool/package.nix
index 6c12ad7d93a2..9fd930821228 100644
--- a/pkgs/os-specific/darwin/by-name/si/sigtool/package.nix
+++ b/pkgs/os-specific/darwin/by-name/si/sigtool/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   openssl,
   libplist,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -26,6 +27,8 @@ stdenv.mkDerivation rec {
 
   installFlags = [ "PREFIX=$(out)" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Tool for working with embedded signatures in Mach-O files";
     homepage = "https://github.com/thefloweringash/sigtool";
