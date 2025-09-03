From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] spdlog: fix build with Catch2 3.9.0
Date: Wed, 03 Sep 2025 21:47:26 +0000
Message-ID: <439991.patch.5ec404e57d62@nixpkgs.nixlore.dev>
In-Reply-To: <439991@nixpkgs.nixlore.dev>
References: <439991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439991/commits/5ec404e57d622232fb6764a757965bd7d776d074
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spdlog/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sp/spdlog/package.nix b/pkgs/by-name/sp/spdlog/package.nix
index 37e08a8dc5a2..fe23aa839f5f 100644
--- a/pkgs/by-name/sp/spdlog/package.nix
+++ b/pkgs/by-name/sp/spdlog/package.nix
@@ -24,6 +24,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-9RhB4GdFjZbCIfMOWWriLAUf9DE/i/+FTXczr0pD0Vg=";
   };
 
+  postPatch = ''
+    # https://github.com/gabime/spdlog/pull/3451
+    substituteInPlace tests/CMakeLists.txt \
+      --replace-fail 'COMMAND ''${test_target})' 'COMMAND ''${test_target} --order decl)'
+  '';
+
   nativeBuildInputs = [ cmake ];
   # Required to build tests, even if they aren't executed
   buildInputs = [ catch2_3 ];
