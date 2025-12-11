From: "affhp" <175476148+affhp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parallel-full: add option to disable unsafe message about $PWD and $OLDPWD
Date: Thu, 11 Dec 2025 23:37:04 +0000
Message-ID: <470012.patch.9460d3614f15@nixpkgs.nixlore.dev>
In-Reply-To: <470012@nixpkgs.nixlore.dev>
References: <470012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470012/commits/9460d3614f15b97a81828fc886e7fd39862f7965
X-GitHub-Login: affhp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parallel-full/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/parallel-full/package.nix b/pkgs/by-name/pa/parallel-full/package.nix
index 4b281fda0194..5159ed8f898f 100644
--- a/pkgs/by-name/pa/parallel-full/package.nix
+++ b/pkgs/by-name/pa/parallel-full/package.nix
@@ -12,6 +12,7 @@
     TextCSV
   ],
   willCite ? false,
+  unsafe ? false,
 }:
 
 symlinkJoin {
@@ -32,6 +33,7 @@ symlinkJoin {
     rm $out/bin/parallel
     makeWrapper ${parallel}/bin/parallel $out/bin/parallel \
       --set PERL5LIB "${perlPackages.makeFullPerlPath extraPerlPackages}" \
-      ${lib.optionalString willCite "--add-flags --will-cite"}
+      ${lib.optionalString willCite "--add-flags --will-cite"} \
+      ${lib.optionalString unsafe "--add-flags --unsafe"}
   '';
 }
