From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] isponsorblocktv: add patch for new pyytlounge unique device IDs
Date: Sat, 28 Nov 2026 17:19:16 +0000
Message-ID: <594645.patch.dc66da133d06@nixpkgs.nixlore.dev>
In-Reply-To: <594645@nixpkgs.nixlore.dev>
References: <594645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594645/commits/dc66da133d06de8a27fbd3aee1003778698b02a0
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isponsorblocktv/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/is/isponsorblocktv/package.nix b/pkgs/by-name/is/isponsorblocktv/package.nix
index 541520b16b54..88184e2576c3 100644
--- a/pkgs/by-name/is/isponsorblocktv/package.nix
+++ b/pkgs/by-name/is/isponsorblocktv/package.nix
@@ -23,6 +23,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
       url = "https://github.com/lukegb/iSponsorBlockTV/commit/110ce5de788ccb262a323f743543e37af914f7fa.patch";
       hash = "sha256-AW9VwFBMDKo3pJCNc/r5b8vrqpcL1bV8jUl/z85x+jE=";
     })
+    # Use unique device_id for iSponsorBlockTV with pyytlounge 3.6.0
+    (fetchpatch {
+      url = "https://github.com/dmunozv04/iSponsorBlockTV/commit/76626e0e3a6603040542f2584cdb7b067d51cb4a.patch";
+      hash = "sha256-fWLlHsP3oYRWTRmt1UFBenmJNwfJR4GwTawUDdssT3g=";
+    })
   ];
 
   build-system = with python3Packages; [
