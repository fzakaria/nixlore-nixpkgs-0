From: "tinger" <tinger@tinger.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] brscan5: add Brother library directory to rpath
Date: Fri, 27 Nov 2026 16:21:19 +0000
Message-ID: <594251.patch.056e878500a6@nixpkgs.nixlore.dev>
In-Reply-To: <594251@nixpkgs.nixlore.dev>
References: <594251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594251/commits/056e878500a6473e8a6a44c0cdd1a143a23623f2
X-GitHub-Login: tingerrr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Brother libraries dlopen each other by soname. They were previously
found by accident, because they were linked into /etc/sane-libs, which
was on LD_LIBRARY_PATH until 290c529d6514178e3e23cea880922fbbae70fa71.
---
 pkgs/by-name/br/brscan5/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/brscan5/package.nix b/pkgs/by-name/br/brscan5/package.nix
index 71bcbc74268d..64eb23743a3d 100644
--- a/pkgs/by-name/br/brscan5/package.nix
+++ b/pkgs/by-name/br/brscan5/package.nix
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
 
       for file in opt/brother/scanner/brscan5/*.so.* opt/brother/scanner/brscan5/brscan_[cg]netconfig; do
         if ! test -L $file; then
-          patchelf --set-rpath ${lib.makeLibraryPath buildInputs} $file
+          patchelf --set-rpath ${lib.makeLibraryPath buildInputs}:$out/opt/brother/scanner/brscan5 $file
         fi
       done
 
