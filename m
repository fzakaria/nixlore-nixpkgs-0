From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] veridian: fix build with rustc 1.99
Date: Fri, 13 Nov 2026 06:47:47 +0000
Message-ID: <587534.patch.15e292630ad9@nixpkgs.nixlore.dev>
In-Reply-To: <587534@nixpkgs.nixlore.dev>
References: <587534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587534/commits/15e292630ad97ef89332a3d455258e6bd40ca02d
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/veridian/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ve/veridian/package.nix b/pkgs/by-name/ve/veridian/package.nix
index cc2193b4d1f7..04a83d15b153 100644
--- a/pkgs/by-name/ve/veridian/package.nix
+++ b/pkgs/by-name/ve/veridian/package.nix
@@ -31,6 +31,12 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-qJQD9HjSrrHdppbLNgLnXCycgzbmPePydZve3A8zGtU=";
 
+  postPatch = ''
+    substituteInPlace "$cargoDepsCopy"/source-registry-0/sv-parser-parser-0.8.3/src/general/compiler_directives.rs \
+      --replace-fail 'IResult<Span, VersionSpecifier>' 'IResult<Span, sv_parser_syntaxtree::VersionSpecifier>' \
+      --replace-fail 'Ok((s, VersionSpecifier { nodes: (a,) }))' 'Ok((s, sv_parser_syntaxtree::VersionSpecifier { nodes: (a,) }))'
+  '';
+
   buildFeatures = [ "slang" ];
 
   nativeBuildInputs = [
