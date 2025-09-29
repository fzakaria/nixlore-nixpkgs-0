From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sage: import GAP update patch
Date: Mon, 29 Sep 2025 02:15:40 +0000
Message-ID: <447048.patch.98ff369a99fd@nixpkgs.nixlore.dev>
In-Reply-To: <447048@nixpkgs.nixlore.dev>
References: <447048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447048/commits/98ff369a99fd84ae255e9c3f480890f9f0ac3c50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sage/sage-src.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
index 706e178e6300..89f8e4c25ab2 100644
--- a/pkgs/by-name/sa/sage/sage-src.nix
+++ b/pkgs/by-name/sa/sage/sage-src.nix
@@ -75,6 +75,13 @@ stdenv.mkDerivation rec {
   # should come from or be proposed to upstream. This list will probably never
   # be empty since dependencies update all the time.
   packageUpgradePatches = [
+    # https://github.com/sagemath/sage/pull/40919, landed in 10.8.beta8
+    (fetchpatch2 {
+      name = "gap-4.15.1-update.patch";
+      url = "https://github.com/sagemath/sage/commit/54d4ddb132cc71ef26b4db1f48afd6736d41cc63.patch?full_index=1";
+      hash = "sha256-PZyOXRsgcsPvgceGGZXet5URJgWiIlCfFx8tvwpLk5A=";
+      excludes = [ "src/doc/zh/constructions/rep_theory.rst" ];
+    })
   ];
 
   patches = nixPatches ++ bugfixPatches ++ packageUpgradePatches;
