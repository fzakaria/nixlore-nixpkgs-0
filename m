From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] fastahack: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:50:33 +0000
Message-ID: <498095.patch.97f3c0e88645@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/97f3c0e88645359246ccfc9feb7a23bae63883e8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastahack/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fastahack/package.nix b/pkgs/by-name/fa/fastahack/package.nix
index 1ab307b61b4b..ebad83d9a5f6 100644
--- a/pkgs/by-name/fa/fastahack/package.nix
+++ b/pkgs/by-name/fa/fastahack/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   installFlags = [ "PREFIX=${placeholder "out"}" ];
 
   passthru.tests = {
-    simple = runCommand "${finalAttrs.pname}-test" { } ''
+    simple = runCommand "fastahack-test" { } ''
       mkdir $out
       cp ${fastahack.src}/tests/* $out
       grep -v ERROR <(${lib.getExe fastahack} $out/correct.fasta 2>&1)
