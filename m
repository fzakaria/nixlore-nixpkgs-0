From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchurl: mitigate the change of pname/version special value
Date: Mon, 03 Nov 2025 16:35:27 +0000
Message-ID: <458150.patch.29153c27e472@nixpkgs.nixlore.dev>
In-Reply-To: <458150@nixpkgs.nixlore.dev>
References: <458150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458150/commits/29153c27e4726166ef6a6ef6e2fd5a2147b2f32a
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mitigate the out-of-tree breakage caused by backward incompatible commit
1ec0227cc062 ("fetchurl: don't treat empty-string name special")
with a compatibility layer that nullify empty pname or version
for Nixpkgs 25.11.
---
 pkgs/build-support/fetchurl/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 5ffb70e3a9f8..3bcf68b6d86b 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -237,6 +237,11 @@ lib.extendMkDerivation {
     in
 
     derivationArgs
+    # Compatibility layer for empty-string pname/version exclusion for Nixpkgs 25.11.
+    // lib.optionalAttrs (!(lib.oldestSupportedReleaseIsAtLeast 2511)) (
+      lib.optionalAttrs (pname == "") { pname = null; }
+      // lib.optionalAttrs (version == "") { version = null; }
+    )
     // {
       name =
         if finalAttrs.pname or null != null && finalAttrs.version or null != null then
