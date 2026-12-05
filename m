From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] omniroute: reduce required RAM during build
Date: Sat, 05 Dec 2026 00:12:29 +0000
Message-ID: <597727.patch.e468063f4984@nixpkgs.nixlore.dev>
In-Reply-To: <597727@nixpkgs.nixlore.dev>
References: <597727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597727/commits/e468063f4984c796b3ad8da9967b5bb0128fe4c0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2caeb82ca607f4565eed56f67e7e000411fd458b)
---
 pkgs/by-name/om/omniroute/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/om/omniroute/package.nix b/pkgs/by-name/om/omniroute/package.nix
index ae3bb7570f6e..5604adcef8fa 100644
--- a/pkgs/by-name/om/omniroute/package.nix
+++ b/pkgs/by-name/om/omniroute/package.nix
@@ -49,6 +49,8 @@ buildNpmPackage (finalAttrs: {
     ONNXRUNTIME_NODE_INSTALL = "skip";
     # See the @swc/core patch above
     SWC_NATIVE_BINDING_CACHE_SKIP_SECURITY_CHECK = "1";
+    # Reduce required RAM during build
+    OMNIROUTE_USE_TURBOPACK = "0";
   };
 
   # Prevent bun trying to download binaries
