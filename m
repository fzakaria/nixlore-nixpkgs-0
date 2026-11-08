From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulk_extractor: fix build with expat 2.9.0
Date: Sun, 08 Nov 2026 03:07:24 +0000
Message-ID: <584813.patch.b5ba8ed40f71@nixpkgs.nixlore.dev>
In-Reply-To: <584813@nixpkgs.nixlore.dev>
References: <584813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584813/commits/b5ba8ed40f71803c3d07a97b5af3748fef8c2654
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulk_extractor/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bu/bulk_extractor/package.nix b/pkgs/by-name/bu/bulk_extractor/package.nix
index fac6f9406711..7a38946270e1 100644
--- a/pkgs/by-name/bu/bulk_extractor/package.nix
+++ b/pkgs/by-name/bu/bulk_extractor/package.nix
@@ -36,6 +36,11 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   enableParallelBuilding = true;
+
+  # expat 2.9.0 deprecated XML_GetCurrentLineNumber; upstream builds with -Werror
+  # https://github.com/libexpat/libexpat/pull/1323
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+
   nativeBuildInputs = [
     pkg-config
     python3
