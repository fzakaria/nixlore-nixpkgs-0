From: "MatthieuGomes" <matthieu.gomes@ensea.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kate: individualized kate program
Date: Tue, 26 May 2026 18:30:43 +0000
Message-ID: <524536.patch.d4368e5d1487@nixpkgs.nixlore.dev>
In-Reply-To: <524536@nixpkgs.nixlore.dev>
References: <524536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524536/commits/d4368e5d14877447b1afbdc3460bfa28723e9fa7
X-GitHub-Login: MatthieuGomes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kate/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/kde/gear/kate/default.nix b/pkgs/kde/gear/kate/default.nix
index 622787ac3877..524dc56d3888 100644
--- a/pkgs/kde/gear/kate/default.nix
+++ b/pkgs/kde/gear/kate/default.nix
@@ -1,4 +1,5 @@
 { mkKdeDerivation }:
 mkKdeDerivation {
   pname = "kate";
+  postUnpack = ''sed -i -z 's/# [a-zA-Z &\(\)]*\necm_optional_add_subdirectory(kwrite)\n*//' $(ls -d */ | grep kate)apps/CMakeLists.txt'';
 }
