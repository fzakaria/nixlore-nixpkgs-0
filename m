From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] trlib: fix for CMake v4
Date: Sat, 20 Sep 2025 14:48:03 +0000
Message-ID: <444660.patch.1e79b45fd6e9@nixpkgs.nixlore.dev>
In-Reply-To: <444660@nixpkgs.nixlore.dev>
References: <444660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444660/commits/1e79b45fd6e9cb107c649f97984823b8a1b4c324
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trlib/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/tr/trlib/package.nix b/pkgs/by-name/tr/trlib/package.nix
index aec21ad636bf..3309a7244e94 100644
--- a/pkgs/by-name/tr/trlib/package.nix
+++ b/pkgs/by-name/tr/trlib/package.nix
@@ -30,6 +30,14 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  # ref. https://github.com/felixlen/trlib/pull/25
+  # This PR was merged upstream, so the patch can be removed on next release
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      "cmake_minimum_required (VERSION 3.1)" \
+      "cmake_minimum_required (VERSION 3.13)"
+  '';
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     blas
