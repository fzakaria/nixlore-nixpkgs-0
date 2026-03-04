From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csxcad: fix build with boost 1.89
Date: Wed, 04 Mar 2026 11:39:34 +0000
Message-ID: <496542.patch.005f826684ad@nixpkgs.nixlore.dev>
In-Reply-To: <496542@nixpkgs.nixlore.dev>
References: <496542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496542/commits/005f826684ad57a25bfa722d3d72dd0475046c47
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finding `boost_system` fails because the stub compiled library of
Boost.System, which has been a header-only library since 1.69, was
removed in 1.89 [1].

Upstream PR: https://github.com/thliebig/CSXCAD/pull/68

[1] https://www.boost.org/releases/1.89.0/
---
 pkgs/by-name/cs/csxcad/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/cs/csxcad/package.nix b/pkgs/by-name/cs/csxcad/package.nix
index 7ee94a9253da..73049736ce80 100644
--- a/pkgs/by-name/cs/csxcad/package.nix
+++ b/pkgs/by-name/cs/csxcad/package.nix
@@ -33,6 +33,15 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/thliebig/CSXCAD/commit/b8ea64e11320910109a49b6da5352e1a1a18a736.patch";
       hash = "sha256-mpQmpvrEDjOKgEAZ5laIIepG+PWqSr637tOY7FQst2s=";
     })
+    # Finding `boost_system` fails because the stub compiled library of
+    # Boost.System, which has been a header-only library since 1.69, was
+    # removed in 1.89.
+    # Upstream PR: https://github.com/thliebig/CSXCAD/pull/68
+    (fetchpatch {
+      name = "boost-1.89.patch";
+      url = "https://github.com/thliebig/CSXCAD/commit/3ec8a3390eced48d919b5261fdaa140197fe40c4.patch";
+      hash = "sha256-3T5m0GbDY8k1EcHWQWWXMA0S1RREpJykfgZRcPcgljQ=";
+    })
   ];
 
   buildInputs = [
