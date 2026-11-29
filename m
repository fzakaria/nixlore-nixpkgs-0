From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] casacore: fix build with libc++
Date: Sun, 29 Nov 2026 15:23:58 +0000
Message-ID: <595082.patch.8417d447d145@nixpkgs.nixlore.dev>
In-Reply-To: <595082@nixpkgs.nixlore.dev>
References: <595082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595082/commits/8417d447d14539b3c41683c7f4a659b4b92132d5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 527f080774b07ddb6012284d3579e016516850a6)
---
 pkgs/by-name/ca/casacore/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ca/casacore/package.nix b/pkgs/by-name/ca/casacore/package.nix
index e3bb41b2d06b..ad153da3096e 100644
--- a/pkgs/by-name/ca/casacore/package.nix
+++ b/pkgs/by-name/ca/casacore/package.nix
@@ -95,6 +95,12 @@ stdenv.mkDerivation (finalAttrs: {
       includes = [ "tables/Dysco/*" ];
       hash = "sha256-j/Ukc6hvfGpWTlw3YZDjgu/UihFxfOoHMatpPP9KcO8=";
     })
+
+    # Fix "no matching function call to arrayTransform" with libc++
+    (fetchpatch {
+      url = "https://github.com/casacore/casacore/commit/14b62e2e44680fb2ac9a933b3bea55cc8e0fd947.patch";
+      hash = "sha256-HsnqopIJYVGPMA7ht+WAaNGipV+6VHW5CjY9Lr8AEJk=";
+    })
   ];
 
   enableParallelBuilding = true;
