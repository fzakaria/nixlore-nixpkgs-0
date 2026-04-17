From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] aligator: fix for gbenchmark < 1.9.5
Date: Fri, 17 Apr 2026 23:40:24 +0000
Message-ID: <511037.patch.b16df6022710@nixpkgs.nixlore.dev>
In-Reply-To: <511037@nixpkgs.nixlore.dev>
References: <511037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511037/commits/b16df60227107a167fb5f070826bfad6d28c3c5c
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/aligator/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/al/aligator/package.nix b/pkgs/by-name/al/aligator/package.nix
index 1a6aaf7da502..cef4597e0a37 100644
--- a/pkgs/by-name/al/aligator/package.nix
+++ b/pkgs/by-name/al/aligator/package.nix
@@ -36,6 +36,20 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8DO+lfM4mk4bA/IOEJlLaOp9snCUBHiw7RRcYEwJC7c=";
   };
 
+  # aligator 0.19.0 expect gbenchmark 1.9.5, which is not merged yet:
+  # https://github.com/NixOS/nixpkgs/pull/506375
+  postPatch = ''
+    substituteInPlace \
+        bench/lqr.cpp \
+        bench/se2-car.cpp \
+        bench/talos-walk.cpp \
+        bench/croc-talos-arm.cpp \
+        bench/gar-riccati.cpp \
+      --replace-fail \
+        "benchmark::Benchmark" \
+        "benchmark::internal::Benchmark"
+  '';
+
   outputs = [
     "doc"
     "out"
