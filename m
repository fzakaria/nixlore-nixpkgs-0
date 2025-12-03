From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julia_111{,-bin}: drop as EOL
Date: Wed, 03 Dec 2025 19:57:28 +0000
Message-ID: <467579.patch.e22f4ddf84f3@nixpkgs.nixlore.dev>
In-Reply-To: <467579@nixpkgs.nixlore.dev>
References: <467579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467579/commits/e22f4ddf84f38db4ee711e6380d8650caf816986
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

julia 1.11 is EOL since a month ago [1]

[1] https://endoflife.date/julia
---
 pkgs/development/compilers/julia/default.nix | 17 -----------------
 pkgs/top-level/aliases.nix                   |  2 ++
 pkgs/top-level/all-packages.nix              |  2 --
 3 files changed, 2 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index f59976263566..4ac5d15d0279 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -25,17 +25,6 @@ in
       };
     }) { }
   );
-  julia_111-bin = wrapJulia (
-    callPackage (import ./generic-bin.nix {
-      version = "1.11.7";
-      sha256 = {
-        x86_64-linux = "aa5924114ecb89fd341e59aa898cd1882b3cb622ca4972582c1518eff5f68c05";
-        aarch64-linux = "f97f80b35c12bdaf40c26f6c55dbb7617441e49c9e6b842f65e8410a388ca6f4";
-        x86_64-darwin = "b2c11315df39da478ab0fa77fb228f3fd818f1eaf42dc5cc1223c703f7122fe5";
-        aarch64-darwin = "74df9d4755a7740d141b04524a631e2485da9d65065d934e024232f7ba0790b6";
-      };
-    }) { }
-  );
   julia_112-bin = wrapJulia (
     callPackage (import ./generic-bin.nix {
       version = "1.12.1";
@@ -63,12 +52,6 @@ in
       ];
     }) { }
   );
-  julia_111 = wrapJulia (
-    callPackage (import ./generic.nix {
-      version = "1.11.7";
-      hash = "sha256-puluy9YAV8kdx6mfwbN1F7Nhot+P0cRv/a0dm86Jln0=";
-    }) { }
-  );
   julia_112 = wrapJulia (
     callPackage (import ./generic.nix {
       version = "1.12.1";
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c6db26d29989..45e5e3ac3dca 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -764,6 +764,8 @@ mapAliases {
   jscoverage = throw "jscoverage has been removed, as it was broken"; # Added 2025-08-25
   julia_19 = throw "Julia 1.9 has reached its end of life and 'julia_19' has been removed. Please use a supported version."; # Added 2025-10-29
   julia_19-bin = throw "Julia 1.9 has reached its end of life and 'julia_19-bin' has been removed. Please use a supported version."; # Added 2025-10-29
+  julia_111 = throw "Julia 1.11 has reached its end of life and 'julia_111' has been removed. Please use a supported version."; # Added 2025-12-03
+  julia_111-bin = throw "Julia 1.11 has reached its end of life and 'julia_111-bin' has been removed. Please use a supported version."; # Added 2025-12-03
   k2pdfopt = throw "'k2pdfopt' has been removed from nixpkgs as it was broken"; # Added 2025-09-27
   k3s_1_30 = throw "'k3s_1_30' has been removed from nixpkgs as it has reached end of life"; # Added 2025-09-01
   kak-lsp = throw "'kak-lsp' has been renamed to/replaced by 'kakoune-lsp'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ff2404eb4ca..05ba4321e334 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4999,10 +4999,8 @@ with pkgs;
 
   inherit (callPackage ../development/compilers/julia { })
     julia_110-bin
-    julia_111-bin
     julia_112-bin
     julia_110
-    julia_111
     julia_112
     ;
 
