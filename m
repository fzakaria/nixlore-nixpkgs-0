From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/25] nncp: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 01:51:03 +0000
Message-ID: <488549.patch.34b4899a0ae5@nixpkgs.nixlore.dev>
In-Reply-To: <488549@nixpkgs.nixlore.dev>
References: <488549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488549/commits/34b4899a0ae59e4895ea4f04f14803730298e6bf
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nn/nncp/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nn/nncp/package.nix b/pkgs/by-name/nn/nncp/package.nix
index 4efa9bf5778f..129558bbc006 100644
--- a/pkgs/by-name/nn/nncp/package.nix
+++ b/pkgs/by-name/nn/nncp/package.nix
@@ -29,8 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # Build parameters
-  CFGPATH = cfgPath;
-  SENDMAIL = "sendmail";
+  env = {
+    CFGPATH = cfgPath;
+    SENDMAIL = "sendmail";
+  };
 
   preConfigure = "export GOCACHE=$NIX_BUILD_TOP/gocache";
 
