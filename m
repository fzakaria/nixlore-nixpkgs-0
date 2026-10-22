From: "Mrmaxmeier" <Mrmaxmeier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mrustc-bootstrap: fix check for capitalised hello-world output
Date: Thu, 22 Oct 2026 09:50:11 +0000
Message-ID: <577263.patch.33c54e37ea98@nixpkgs.nixlore.dev>
In-Reply-To: <577263@nixpkgs.nixlore.dev>
References: <577263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577263/commits/33c54e37ea98bedf5f73cadaa25a1a719210b68a
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mrustc/bootstrap.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/mrustc/bootstrap.nix b/pkgs/development/compilers/mrustc/bootstrap.nix
index 8105b0e11db1..a3e9a370663f 100644
--- a/pkgs/development/compilers/mrustc/bootstrap.nix
+++ b/pkgs/development/compilers/mrustc/bootstrap.nix
@@ -121,7 +121,7 @@ stdenv.mkDerivation rec {
   doCheck = true;
   checkPhase = ''
     runHook preCheck
-    run_rustc/${outputDir}/prefix/bin/hello_world | grep "hello, world"
+    run_rustc/${outputDir}/prefix/bin/hello_world | grep -F "Hello, world!"
     runHook postCheck
   '';
 
