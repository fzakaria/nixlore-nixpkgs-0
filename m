From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbcl: set __structuredAttrs and strictDeps
Date: Sat, 18 Apr 2026 15:12:02 +0000
Message-ID: <511170.patch.608d9feb412b@nixpkgs.nixlore.dev>
In-Reply-To: <511170@nixpkgs.nixlore.dev>
References: <511170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511170/commits/608d9feb412b4f4ce02bfeba765d61eee88d1369
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sbcl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index 9a650854de2f..ddb5dc2d07e2 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -77,6 +77,8 @@ in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sbcl";
   inherit version;
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchurl {
     # Changing the version shouldn’t change the source for the
