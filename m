From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] eigen: backport CUDA-enabled CHOLMOD include fix
Date: Fri, 30 Jan 2026 01:42:41 +0000
Message-ID: <485208.patch.797820d1206d@nixpkgs.nixlore.dev>
In-Reply-To: <485208@nixpkgs.nixlore.dev>
References: <485208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485208/commits/797820d1206d73c891fc806df5b1510abee11402
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetch the upstream removal of the redundant extern "C" wrapper around
cholmod.h. CHOLMOD provides its own C linkage guards, while its CUDA
headers contain C++ declarations that must retain C++ linkage.

Normalize the older 3.4.1 include indentation before applying the patch.
Upstream: https://gitlab.com/libeigen/eigen/-/merge_requests/1561

Assisted-by: Codex (GPT-6)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ei/eigen/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/ei/eigen/package.nix b/pkgs/by-name/ei/eigen/package.nix
index 7700878c1122..537582ce0935 100644
--- a/pkgs/by-name/ei/eigen/package.nix
+++ b/pkgs/by-name/ei/eigen/package.nix
@@ -24,6 +24,13 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
+    # Fix CUDA-enabled CHOLMOD headers being included inside extern "C".
+    # https://gitlab.com/libeigen/eigen/-/merge_requests/1561
+    (fetchpatch {
+      name = "eigen-cholmod-cuda.patch";
+      url = "https://gitlab.com/libeigen/eigen/-/commit/0b3df4a6e622e7ffbd17240ee6f245db27aadb12.patch";
+      hash = "sha256-JSJyPwWESZPfVJSWJXX9RIqS0eyS7hpH4SoXZMgfJcQ=";
+    })
     # fix bug1213 test
     # ref https://gitlab.com/libeigen/eigen/-/merge_requests/2005 merged upstream
     (fetchpatch {
@@ -32,6 +39,12 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  prePatch = ''
+    # Match the include indentation used by the upstream CHOLMOD patch.
+    substituteInPlace Eigen/CholmodSupport \
+      --replace-fail '  #include <cholmod.h>' '#include <cholmod.h>'
+  '';
+
   nativeBuildInputs = [
     cmake
   ];
