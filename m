From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] mupdf: fix vendored freeglut build with cmake 4
Date: Sun, 21 Sep 2025 05:31:54 +0000
Message-ID: <444862.patch.aed017224490@nixpkgs.nixlore.dev>
In-Reply-To: <444862@nixpkgs.nixlore.dev>
References: <444862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444862/commits/aed017224490f9bbfc09b8561a3a62f1600bfac7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mupdf/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/mu/mupdf/package.nix b/pkgs/by-name/mu/mupdf/package.nix
index 663afebde3b7..739c52db2bd9 100644
--- a/pkgs/by-name/mu/mupdf/package.nix
+++ b/pkgs/by-name/mu/mupdf/package.nix
@@ -57,6 +57,14 @@ let
       rev = "13ae6aa2c2f9a7b4266fc2e6116c876237f40477";
       hash = "sha256-0fuE0lm9rlAaok2Qe0V1uUrgP4AjMWgp3eTbw8G6PMM=";
     };
+
+    patches = [ ];
+
+    # cmake 4 compatibility, upstream is dead
+    postPatch = ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 2.8.8 FATAL_ERROR)" "CMAKE_MINIMUM_REQUIRED(VERSION 3.10 FATAL_ERROR)"
+    '';
   });
 
 in
