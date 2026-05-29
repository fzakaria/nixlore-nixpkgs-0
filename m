From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildMozillaMach: establish MOZ_PKG_FORMAT forward compat
Date: Fri, 29 May 2026 13:59:18 +0000
Message-ID: <525586.patch.76575a23ce2b@nixpkgs.nixlore.dev>
In-Reply-To: <525586@nixpkgs.nixlore.dev>
References: <525586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525586/commits/76575a23ce2b4c6759857d4a06bb04b00e9e77a9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lowercae `tar` will throw a KeyError in future mach versions.

(cherry picked from commit cb9090f062a98ceb6279658ce5c93e1fa7efb7b2)
---
 pkgs/build-support/build-mozilla-mach/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 4b036b558c45..67312aa0e186 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -595,7 +595,7 @@ buildStdenv.mkDerivation {
 
   profilingPhase = lib.optionalString pgoSupport ''
     # Avoid compressing the instrumented build with high levels of compression
-    export MOZ_PKG_FORMAT=tar
+    export MOZ_PKG_FORMAT=TAR
 
     # Package up Firefox for profiling
     ./mach package
