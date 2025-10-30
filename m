From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystfel: fix cmake4 error
Date: Thu, 30 Oct 2025 15:26:30 +0000
Message-ID: <457017.patch.598a65ae09ee@nixpkgs.nixlore.dev>
In-Reply-To: <457017@nixpkgs.nixlore.dev>
References: <457017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457017/commits/598a65ae09eec76eae37ff61c1c6272804ef85a4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/physics/crystfel/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
index 9c3ffb16c186..d495349aa75e 100644
--- a/pkgs/applications/science/physics/crystfel/default.nix
+++ b/pkgs/applications/science/physics/crystfel/default.nix
@@ -185,6 +185,12 @@ let
       })
     ];
 
+    postPatch = ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail "cmake_minimum_required(VERSION 3.0.0)" \
+                       "cmake_minimum_required(VERSION 3.10)"
+    '';
+
     nativeBuildInputs = [ cmake ];
     buildInputs = [
       hdf5
