From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] eigenrand: fix for eigen 3.4.1
Date: Thu, 02 Oct 2025 14:14:34 +0000
Message-ID: <447997.patch.ba1a5001c945@nixpkgs.nixlore.dev>
In-Reply-To: <447997@nixpkgs.nixlore.dev>
References: <447997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447997/commits/ba1a5001c945a81c5271eb276cb92174d61a4e59
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eigenrand/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ei/eigenrand/package.nix b/pkgs/by-name/ei/eigenrand/package.nix
index 954c1fa296c2..2b35100d103f 100644
--- a/pkgs/by-name/ei/eigenrand/package.nix
+++ b/pkgs/by-name/ei/eigenrand/package.nix
@@ -2,6 +2,7 @@
   cmake,
   eigen,
   fetchFromGitHub,
+  fetchpatch,
   gtest,
   lib,
   stdenv,
@@ -18,6 +19,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-mrpkWIb6kfLvppmIfzhjF1/3m1zSd8XG1D07V6Zjlu0=";
   };
 
+  patches = [
+    # ref. https://github.com/bab2min/EigenRand/pull/61 merged upstream
+    (fetchpatch {
+      name = "support-eigen-341.patch";
+      url = "https://github.com/bab2min/EigenRand/commit/8114df93b4c8a84a4f853380f0875a2c9d683cd0.patch";
+      hash = "sha256-2KivLlyYGSRZurtxLghNfWwUNEUNWZdC6q+H65EPLnQ=";
+    })
+  ];
+
   # Avoid downloading googletest: we already have it.
   postPatch = ''
     substituteInPlace CMakeLists.txt --replace-fail \
