From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] microhs: make alias/shortcut for haskell.compiler.microhs
Date: Wed, 12 Nov 2025 03:58:43 +0000
Message-ID: <460845.patch.903ce1aac6c5@nixpkgs.nixlore.dev>
In-Reply-To: <460845@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845/commits/903ce1aac6c503cd4f8a091dbb849e226948e0b8
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11eb191e29f0..f7125655a811 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4265,6 +4265,9 @@ with pkgs;
         haskell.compiler.ghc910
     );
 
+  # TODO(@NixOS/haskell): deprecate this alias?
+  microhs = targetPackages.haskell.packages.microhs.ghc or haskell.compiler.microhs;
+
   alex = haskell.lib.compose.justStaticExecutables haskellPackages.alex;
 
   happy = haskell.lib.compose.justStaticExecutables haskellPackages.happy;
