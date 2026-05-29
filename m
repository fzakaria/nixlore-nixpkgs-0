From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildMozillaMach: establish MOZ_PKG_FORMAT forward compat
Date: Fri, 29 May 2026 13:58:57 +0000
Message-ID: <525585.patch.73835e704309@nixpkgs.nixlore.dev>
In-Reply-To: <525585@nixpkgs.nixlore.dev>
References: <525585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525585/commits/73835e7043095749c8244ecf672e4aaa4aa723c2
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
index ed1ee3fc08d6..060b064f59ec 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -640,7 +640,7 @@ buildStdenv.mkDerivation {
 
   profilingPhase = lib.optionalString pgoSupport ''
     # Avoid compressing the instrumented build with high levels of compression
-    export MOZ_PKG_FORMAT=tar
+    export MOZ_PKG_FORMAT=TAR
 
     # Package up Firefox for profiling
     ./mach package
