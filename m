From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] buildMozillaMach: use cheap tar archive for packaging during profiling
Date: Mon, 25 Aug 2025 03:49:55 +0000
Message-ID: <436667.patch.9aa5a393f174@nixpkgs.nixlore.dev>
In-Reply-To: <436667@nixpkgs.nixlore.dev>
References: <436667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436667/commits/9aa5a393f17415b1ee636081128a492ca1cc4baa
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default Firefox wants to use xz -9 --extreme here, which costs us
a not so insigificant number of minutes leading up to profiling.
---
 pkgs/build-support/build-mozilla-mach/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index ad0f61192908..10304f4819d5 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -599,6 +599,9 @@ buildStdenv.mkDerivation {
   ++ extraBuildInputs;
 
   profilingPhase = lib.optionalString pgoSupport ''
+    # Avoid compressing the instrumented build with high levels of compression
+    export MOZ_PKG_FORMAT=tar
+
     # Package up Firefox for profiling
     ./mach package
 
