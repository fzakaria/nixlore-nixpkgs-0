From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] infer: mark as broken on darwin
Date: Tue, 22 Sep 2026 17:46:37 +0000
Message-ID: <565950.patch.4edeefa71382@nixpkgs.nixlore.dev>
In-Reply-To: <565950@nixpkgs.nixlore.dev>
References: <565950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565950/commits/4edeefa71382a81e290eb9addac12b3bc071a705
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/infer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/in/infer/package.nix b/pkgs/by-name/in/infer/package.nix
index eed9dec8d202..6e34ed9016f2 100644
--- a/pkgs/by-name/in/infer/package.nix
+++ b/pkgs/by-name/in/infer/package.nix
@@ -244,6 +244,8 @@ stdenv.mkDerivation {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.kacper-uminski ];
     platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    # ocaml dependency is failing on darwin
+    badPlatforms = lib.platforms.darwin;
     mainProgram = "infer";
   };
 }
