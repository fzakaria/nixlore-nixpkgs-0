From: "Mahyar Mirrashed" <mah.mirr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onepassword-sdk: add py.typed for PEP 561 compliance
Date: Sun, 31 May 2026 05:35:00 +0000
Message-ID: <526222.patch.7ce39cfffbf4@nixpkgs.nixlore.dev>
In-Reply-To: <526222@nixpkgs.nixlore.dev>
References: <526222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526222/commits/7ce39cfffbf4f8dcfb5cdfc63ef2a6b77f714e31
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/onepassword-sdk/default.nix         | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/onepassword-sdk/default.nix b/pkgs/development/python-modules/onepassword-sdk/default.nix
index 9b2538dd873d..74d3471bbd5d 100644
--- a/pkgs/development/python-modules/onepassword-sdk/default.nix
+++ b/pkgs/development/python-modules/onepassword-sdk/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -22,6 +23,15 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-mMmHC5zBY1w+Y+NAZJkP7m1CqErwCv2bMNAo1TTNm6E=";
   };
 
+  patches = [
+    # Add PEP 561 py.typed marker; remove when upstreamed in next release.
+    # https://github.com/1Password/onepassword-sdk-python/issues/220
+    (fetchpatch {
+      url = "https://github.com/1Password/onepassword-sdk-python/commit/42c0e2e9e4af861174f70b73ef4bfa138e6a3834.patch";
+      hash = "sha256-twSwe6ShQH0sWxIlzWGuz+dKr+bb4cNVvFKfPHBg2rw=";
+    })
+  ];
+
   build-system = [
     setuptools
   ];
