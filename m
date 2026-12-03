From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] omniroute: reduce required RAM during build
Date: Thu, 03 Dec 2026 23:13:14 +0000
Message-ID: <597252.patch.2caeb82ca607@nixpkgs.nixlore.dev>
In-Reply-To: <597252@nixpkgs.nixlore.dev>
References: <597252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597252/commits/2caeb82ca607f4565eed56f67e7e000411fd458b
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
