From: "Katsumi Takeuchi" <contact@recutita.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-oneapi-toolkit: fix C++ standard library headers in stdenv
Date: Sat, 26 Sep 2026 05:55:18 +0000
Message-ID: <567067.patch.91ed2817f7ed@nixpkgs.nixlore.dev>
In-Reply-To: <567067@nixpkgs.nixlore.dev>
References: <567067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567067/commits/91ed2817f7edf3619df25d1a06cceddfb98574db
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapped icpx could not find libstdc++ headers, so any C++ source
failed with e.g. "'type_traits' file not found". This broke the
headers-available and sycl-compile passthru tests.

cc-wrapper only adds libstdc++ include paths when the compiler sets
langCC, which the unwrapped icpx shim did not. Set it.

Assisted-by: Claude Code with Opus 5.5 medium (Anthropic)
---
 pkgs/by-name/in/intel-oneapi-toolkit/stdenv.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/stdenv.nix b/pkgs/by-name/in/intel-oneapi-toolkit/stdenv.nix
index f813889df3e8..dd14dfa7bd3e 100644
--- a/pkgs/by-name/in/intel-oneapi-toolkit/stdenv.nix
+++ b/pkgs/by-name/in/intel-oneapi-toolkit/stdenv.nix
@@ -30,7 +30,12 @@ let
       chmod +x $out/bin/clang
     '';
 
-    passthru.isClang = true;
+    passthru = {
+      isClang = true;
+      langC = true;
+      # cc-wrapper adds libstdc++ include paths only when this is set.
+      langCC = true;
+    };
 
     # icpx rejects these flags for the SPIR-V device target (spir64-unknown-unknown).
     hardeningUnsupportedFlags = [
