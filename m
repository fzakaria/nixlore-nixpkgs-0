From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] buildPgrxExtension: enable __structuredAttrs
Date: Thu, 24 Sep 2026 18:50:30 +0000
Message-ID: <566600.patch.eeafdcf8ffbe@nixpkgs.nixlore.dev>
In-Reply-To: <566600@nixpkgs.nixlore.dev>
References: <566600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566600/commits/eeafdcf8ffbe75cc2e07a47974cef72913b86f90
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
index ecffd2a3f5f5..df4cc7fa1202 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
@@ -124,6 +124,8 @@ lib.extendMkDerivation {
       cargoPgrxFlags' = lib.escapeShellArgs cargoPgrxFlags;
     in
     {
+      __structuredAttrs = true;
+
       buildInputs = (args.buildInputs or [ ]);
 
       nativeBuildInputs =
