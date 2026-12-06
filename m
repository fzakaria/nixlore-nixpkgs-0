From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] miniupnpc: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:15:50 +0000
Message-ID: <598344.patch.9a19b4d98bff@nixpkgs.nixlore.dev>
In-Reply-To: <598344@nixpkgs.nixlore.dev>
References: <598344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598344/commits/9a19b4d98bff393ef2706fef4678907e6d34234e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miniupnpc/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/mi/miniupnpc/package.nix b/pkgs/by-name/mi/miniupnpc/package.nix
index 8c4644f109e1..3a76e65a1bde 100644
--- a/pkgs/by-name/mi/miniupnpc/package.nix
+++ b/pkgs/by-name/mi/miniupnpc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchpatch,
+  bashNonInteractive,
   cmake,
   versionCheckHook,
   nixosTests,
@@ -31,8 +32,14 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ cmake ];
 
+  # Shebang of external-ip
+  buildInputs = [ bashNonInteractive ];
+
   cmakeFlags = [
     (lib.cmakeBool "UPNPC_BUILD_SHARED" (!stdenv.hostPlatform.isStatic))
     (lib.cmakeBool "UPNPC_BUILD_STATIC" stdenv.hostPlatform.isStatic)
