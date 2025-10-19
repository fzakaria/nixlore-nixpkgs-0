From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] openroad: skip check on linux-aarch64
Date: Sun, 19 Oct 2025 17:08:41 +0000
Message-ID: <453562.patch.6eb1832216ca@nixpkgs.nixlore.dev>
In-Reply-To: <453562@nixpkgs.nixlore.dev>
References: <453562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453562/commits/6eb1832216ca89e4c18b1f1f351acbfd978e6551
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openroad/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
index 33f61e9271f3..1a2fe52c2111 100644
--- a/pkgs/by-name/op/openroad/package.nix
+++ b/pkgs/by-name/op/openroad/package.nix
@@ -118,7 +118,8 @@ stdenv.mkDerivation rec {
 
   # Upstream uses vendored package versions for some dependencies, so regression testing is prudent
   # to see if there are any breaking changes in unstable that should be vendored as well.
-  doCheck = !stdenv.hostPlatform.isDarwin; # it seems to hang on darwin
+  doCheck =
+    !(stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64)); # it seems to hang on darwin and linux-aarch64
   checkPhase = ''
     make test
     ../test/regression
