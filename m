From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tinygrad: disable test that fails under Torch 2.15
Date: Fri, 13 Nov 2026 19:12:14 +0000
Message-ID: <587805.patch.fe252f7f8a48@nixpkgs.nixlore.dev>
In-Reply-To: <587805@nixpkgs.nixlore.dev>
References: <587805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587805/commits/fe252f7f8a488183e2e4e9364723f9d0a0b3bdf4
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinygrad/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index 10ea6b91ae3d..7d5916bdff47 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -262,6 +262,7 @@ buildPythonPackage (finalAttrs: {
     # but interferes with local builds
     "test_xlm_roberta_large"
     # RuntimeError: Calculated output H: 0 W: 5 must be >= 1 in every dimension (input H: 5, W: 5)
+    "test_pad_reflect_mode"
     "test_pad_replicate_mode"
     # Exception: backward pass tensor 0 failed shape (5,)
     "test_clip"
