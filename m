From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] serd: add pkgConfigModules/testMetaPkgConfig
Date: Mon, 09 Nov 2026 16:53:17 +0000
Message-ID: <585575.patch.40529cb64453@nixpkgs.nixlore.dev>
In-Reply-To: <585575@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575/commits/40529cb6445363e5ea4bf54e1129e81fc5572a82
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/serd/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/se/serd/package.nix b/pkgs/by-name/se/serd/package.nix
index 71811d64f29e..6edca008447b 100644
--- a/pkgs/by-name/se/serd/package.nix
+++ b/pkgs/by-name/se/serd/package.nix
@@ -11,6 +11,7 @@
   sphinx,
   sphinxygen,
   writeScript,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -59,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
           sort -V | tail -n1)"
       update-source-version ${finalAttrs.pname} "$new_version"
     '';
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   __structuredAttrs = true;
@@ -70,5 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ samueltardieu ];
     mainProgram = "serdi";
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "serd-0" ];
   };
 })
