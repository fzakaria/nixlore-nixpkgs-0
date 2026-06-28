From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildDubPackage: remove-references to all outputs of `compiler`
Date: Sun, 28 Jun 2026 21:22:51 +0000
Message-ID: <536447.patch.b5ce98eff275@nixpkgs.nixlore.dev>
In-Reply-To: <536447@nixpkgs.nixlore.dev>
References: <536447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536447/commits/b5ce98eff275f654b9a95674629f6509e59c6464
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dlang/builddubpackage/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/dlang/builddubpackage/default.nix b/pkgs/build-support/dlang/builddubpackage/default.nix
index 8c9937ef50a9..8ce675a5644b 100644
--- a/pkgs/build-support/dlang/builddubpackage/default.nix
+++ b/pkgs/build-support/dlang/builddubpackage/default.nix
@@ -58,10 +58,12 @@ lib.extendMkDerivation {
       preFixup = ''
         ${args.preFixup or ""}
 
-        find "$out" -type f -exec remove-references-to -t ${compiler} '{}' +
+        find "$out" -type f -exec remove-references-to ${
+          lib.concatMapStringsSep " " (output: "-t ${output}") compiler.all
+        } '{}' +
       '';
 
-      disallowedReferences = args.disallowedReferences or [ compiler ];
+      disallowedReferences = args.disallowedReferences or compiler.all;
 
       meta = {
         platforms = dub.meta.platforms;
