From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lz4: enable strictDeps
Date: Sun, 18 Oct 2026 16:50:48 +0000
Message-ID: <575660.patch.a0456311ada7@nixpkgs.nixlore.dev>
In-Reply-To: <575660@nixpkgs.nixlore.dev>
References: <575660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575660/commits/a0456311ada74999edaeb4320e1f93433043e886
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lz/lz4/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lz/lz4/package.nix b/pkgs/by-name/lz/lz4/package.nix
index 2867c023364f..1dd1396a2c99 100644
--- a/pkgs/by-name/lz/lz4/package.nix
+++ b/pkgs/by-name/lz/lz4/package.nix
@@ -22,10 +22,12 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
-  buildInputs = lib.optionals finalAttrs.finalPackage.doCheck [
+  nativeCheckInputs = lib.optionals finalAttrs.finalPackage.doCheck [
     valgrind
   ];
 
+  strictDeps = true;
+
   outputs = [
     "dev"
     "lib"
