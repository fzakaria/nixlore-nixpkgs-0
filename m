From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ncps: fix checkPhase - remove subPackages
Date: Sun, 22 Feb 2026 08:43:23 +0000
Message-ID: <492975.patch.8c5238c17e42@nixpkgs.nixlore.dev>
In-Reply-To: <492975@nixpkgs.nixlore.dev>
References: <492975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492975/commits/8c5238c17e426e610ee42cab24478847abaa0de5
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

subPackages limits the Go packages built and tested, use
excludedPackages instead.
---
 pkgs/by-name/nc/ncps/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nc/ncps/package.nix b/pkgs/by-name/nc/ncps/package.nix
index 08c70b879673..197ffc0c52e0 100644
--- a/pkgs/by-name/nc/ncps/package.nix
+++ b/pkgs/by-name/nc/ncps/package.nix
@@ -45,7 +45,10 @@ buildGoModule (finalAttrs: {
     "-X github.com/kalbasit/ncps/pkg/ncps.Version=v${finalAttrs.version}"
   ];
 
-  subPackages = [ "." ];
+  excludedPackages = [
+    "nix/dbmate-wrapper/src"
+    "nix/gen-db-wrappers/src"
+  ];
 
   buildInputs = [ xz ];
 
