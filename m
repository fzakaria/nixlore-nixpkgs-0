From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] go: remove build binaries when cross-compiling to Windows
Date: Mon, 21 Sep 2026 23:09:36 +0000
Message-ID: <565671.patch.78e2ba7d53c8@nixpkgs.nixlore.dev>
In-Reply-To: <565671@nixpkgs.nixlore.dev>
References: <565671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565671/commits/78e2ba7d53c8a8ec0eb0c6a6a86924de6ce6669f
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
index 9fedb3fdba15..d4bdb716d8af 100644
--- a/pkgs/development/compilers/go/generic.nix
+++ b/pkgs/development/compilers/go/generic.nix
@@ -136,8 +136,9 @@ lib.extendMkDerivation {
         in
         # When we're cross-compiling to another OS or architecture, Go puts our architecture's binaries as bin/go{,fmt},
         # and their binaries as bin/$goos_$goarch/go{,fmt}. We only want the host binaries, so when build/host GOOS/GOARCH differ,
-        # move the host binaries over the build binaries. Also remove other stuff just for the build platform.
+        # remove the build binaries and move over the host binaries. Also remove other stuff just for the build platform.
         lib.optionalString isCrossGo ''
+          find bin -maxdepth 1 -type f -delete
           mv bin/*_*/* bin
           rmdir bin/*_*
           rm -rf pkg/${GOHOSTOS}_${GOHOSTARCH} pkg/tool/${GOHOSTOS}_${GOHOSTARCH}
