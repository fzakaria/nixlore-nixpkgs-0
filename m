From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clamtk: enable strictDeps, enable structuredAttrs
Date: Sat, 24 Oct 2026 10:30:11 +0000
Message-ID: <578270.patch.1faf9a528889@nixpkgs.nixlore.dev>
In-Reply-To: <578270@nixpkgs.nixlore.dev>
References: <578270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578270/commits/1faf9a528889f57bed14bc2c1937b976df0fb489
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clamtk/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cl/clamtk/package.nix b/pkgs/by-name/cl/clamtk/package.nix
index 83045f62dec6..760c0739c4cf 100644
--- a/pkgs/by-name/cl/clamtk/package.nix
+++ b/pkgs/by-name/cl/clamtk/package.nix
@@ -37,6 +37,8 @@ perlPackages.buildPerlPackage rec {
     Gtk3
   ];
 
+  strictDeps = true;
+
   preConfigure = "touch Makefile.PL";
   # no tests implemented
   doCheck = false;
@@ -81,6 +83,8 @@ perlPackages.buildPerlPackage rec {
     )
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = ''
       Easy to use, lightweight front-end for ClamAV (Clam Antivirus).
