From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins: update on 2025-12-19
Date: Fri, 19 Dec 2025 14:18:45 +0000
Message-ID: <472399.patch.9db45a04b5a9@nixpkgs.nixlore.dev>
In-Reply-To: <472399@nixpkgs.nixlore.dev>
References: <472399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472399/commits/9db45a04b5a916ebc07a18c686f5553a52eaccf3
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../editors/vim/plugins/generated.nix         | 460 ++++++++----------
 .../editors/vim/plugins/overrides.nix         |   6 +-
 .../plugins/patches/tsc.nvim/fix-path.patch   |  13 -
 3 files changed, 207 insertions(+), 272 deletions(-)
 delete mode 100644 pkgs/applications/editors/vim/plugins/patches/tsc.nvim/fix-path.patch

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index cfa071e2e4c6..ee587083d0ec 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -165,12 +165,12 @@ final: prev: {
 
   Ionide-vim = buildVimPlugin {
     pname = "Ionide-vim";
-    version = "0-unstable-2025-05-11";
+    version = "0-unstable-2025-12-19";
     src = fetchFromGitHub {
       owner = "ionide";
       repo = "Ionide-vim";
-      rev = "6d6583e4a23333b3bc6f7af5d2cbffed377c15a9";
-      hash = "sha256-igD6XP+4EYH216W5INRXMAzSURRCJ51zNm3C6VPwahQ=";
+      rev = "14ad501ffe4cf2fdcd8e1d4d613cafcc6d878583";
+      hash = "sha256-zSXPIHhlRv+vuKal0fyVTh87PKUJSmNsnp2Uz5SX6yQ=";
     };
     meta.homepage = "https://github.com/ionide/Ionide-vim/";
     meta.hydraPlatforms = [ ];
@@ -412,12 +412,12 @@ final: prev: {
 
   SchemaStore-nvim = buildVimPlugin {
     pname = "SchemaStore.nvim";
-    version = "0-unstable-2025-12-13";
+    version = "0-unstable-2025-12-18";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "SchemaStore.nvim";
-      rev = "48dba219db5d45baad6f7491e754706f74d12676";
-      hash = "sha256-vXcjzd80kX4vYSJVSwOy7/K4NHpABzw32bf8LR/VoLg=";
+      rev = "806187c790d93625564708c286e16142d87a5cc9";
+      hash = "sha256-OdyC+4pJ5AAKrThY9d3yjCe34J3WsJMjd+kzjg1TqQ0=";
     };
     meta.homepage = "https://github.com/b0o/SchemaStore.nvim/";
     meta.hydraPlatforms = [ ];
@@ -1168,12 +1168,12 @@ final: prev: {
 
   auto-fix-return-nvim = buildVimPlugin {
     pname = "auto-fix-return.nvim";
-    version = "0.2.2-unstable-2025-12-16";
+    version = "0.3.0-unstable-2025-12-18";
     src = fetchFromGitHub {
       owner = "Jay-Madden";
       repo = "auto-fix-return.nvim";
-      rev = "010462311fca08f1fb790811d69d03620b6d6ba7";
-      hash = "sha256-sqnRP0wr25FS3JzwoPCZizkfwbepwj7/9i+TuBQJisk=";
+      rev = "ae72ee36ccb90c8441820313bf9dff81a08c0932";
+      hash = "sha256-4x1LEBx1ufL+cq4T3uYxGO7zV1I3p2FckjMWdhK0Lbs=";
     };
     meta.homepage = "https://github.com/Jay-Madden/auto-fix-return.nvim/";
     meta.hydraPlatforms = [ ];
@@ -1780,12 +1780,12 @@ final: prev: {
 
   blink-ripgrep-nvim = buildVimPlugin {
     pname = "blink-ripgrep.nvim";
-    version = "2.2.0-unstable-2025-12-15";
+    version = "2.2.1-unstable-2025-12-19";
     src = fetchFromGitHub {
       owner = "mikavilpas";
       repo = "blink-ripgrep.nvim";
-      rev = "1452099314b50bf0e0cc98d5d288fdbff17b41b6";
-      hash = "sha256-Iw+ZULfj2uuJ2+u3R1glxCX6Y1zvry7Fuubbr9n4VY0=";
+      rev = "e27c411ee282d803e54092ea7b5dd23f291997e5";
+      hash = "sha256-8mJ0kCVpKs8T6jA8kiD7KuyQEPEbF4FBFRpLcsdk9EU=";
     };
     meta.homepage = "https://github.com/mikavilpas/blink-ripgrep.nvim/";
     meta.hydraPlatforms = [ ];
@@ -2300,12 +2300,12 @@ final: prev: {
 
   cmake-tools-nvim = buildVimPlugin {
     pname = "cmake-tools.nvim";
-    version = "0-unstable-2025-12-14";
+    version = "0-unstable-2025-12-18";
     src = fetchFromGitHub {
       owner = "Civitasv";
       repo = "cmake-tools.nvim";
-      rev = "02d109f18ccbfc527d70f14fefa226d20c014924";
-      hash = "sha256-snSVYP7YXGDAIAbT9/uD8d+sx8WfrK+PEKXjB66orOc=";
+      rev = "f34418d7aa57c730ee91b3e45e7612978506fcf3";
+      hash = "sha256-qv0/H+pb2RYc4aqxka1ucvXe2nu6r7c1OpPBBtwFf8o=";
     };
     meta.homepage = "https://github.com/Civitasv/cmake-tools.nvim/";
     meta.hydraPlatforms = [ ];
@@ -3080,12 +3080,12 @@ final: prev: {
 
   coc-nvim = buildVimPlugin {
     pname = "coc.nvim";
-    version = "0.0.82-unstable-2025-12-15";
+    version = "0.0.82-unstable-2025-12-18";
     src = fetchFromGitHub {
       owner = "neoclide";
       repo = "coc.nvim";
-      rev = "2b01821065d13d6ad29062b34900c6499b582ac5";
-      hash = "sha256-Wz1HgmwBTzrlJTWFmYqT3r424N1xVPH0B/WPOjl37Sc=";
+      rev = "8fe98adc8c7dc9c157648fa95e394b5d7bfa5ebc";
+      hash = "sha256-V2JtuLfs/PbXIs+cPv8VpXBhZB1uWJbut/TWElpmirE=";
     };
     meta.homepage = "https://github.com/neoclide/coc.nvim/";
     meta.hydraPlatforms = [ ];
@@ -3158,12 +3158,12 @@ final: prev: {
 
   codecompanion-nvim = buildVimPlugin {
     pname = "codecompanion.nvim";
-    version = "18.1.1-unstable-2025-12-15";
+    version = "18.2.1-unstable-2025-12-19";
     src = fetchFromGitHub {
       owner = "olimorris";
       repo = "codecompanion.nvim";
-      rev = "4c1df6d65548dc08d7bea9ce8e320843672bc90a";
-      hash = "sha256-HWl0j2teGKSiYbJ9MVZ4rSv70Bk17CaG8ac+xwZ8MW4=";
+      rev = "57232d7aedcc0675933fe5596d3167029d9057a8";
+      hash = "sha256-94uX1Ie+BiKSPGCYcUwoZ6DZwSz8tUxaNsa+xTv1ejw=";
     };
     meta.homepage = "https://github.com/olimorris/codecompanion.nvim/";
     meta.hydraPlatforms = [ ];
@@ -3442,19 +3442,6 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
-  completion-treesitter = buildVimPlugin {
-    pname = "completion-treesitter";
-    version = "0.1-unstable-2020-06-26";
-    src = fetchFromGitHub {
-      owner = "nvim-treesitter";
-      repo = "completion-treesitter";
-      rev = "45c9b2faff4785539a0d0c655440c2465fed985a";
-      hash = "sha256-dPSMdyW4KsEjSDfITFruu+jNrAVOuvzCKgj/M/9v76Y=";
-    };
-    meta.homepage = "https://github.com/nvim-treesitter/completion-treesitter/";
-    meta.hydraPlatforms = [ ];
-  };
-
   concealedyank-vim = buildVimPlugin {
     pname = "concealedyank.vim";
     version = "0-unstable-2013-03-24";
@@ -3483,12 +3470,12 @@ final: prev: {
 
   conform-nvim = buildVimPlugin {
     pname = "conform.nvim";
-    version = "9.1.0-unstable-2025-12-14";
+    version = "9.1.0-unstable-2025-12-19";
     src = fetchFromGitHub {
       owner = "stevearc";
       repo = "conform.nvim";
-      rev = "9b8fa5e0b78168f68bee9bf886dc20f287c61e02";
-      hash = "sha256-4nEMsRSSjDizA+z3w+2tqWGjf78qjYLuF7Itj82vhmA=";
+      rev = "41715945edf518ca73a9bd63ab6cdc23dd5c7b33";
+      hash = "sha256-jC1RC/sUgfvSkFp381zOPdwSGAz44gKoaqaZMprFkeE=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/stevearc/conform.nvim/";
@@ -3757,12 +3744,12 @@ final: prev: {
 
   cspell-nvim = buildVimPlugin {
     pname = "cspell.nvim";
-    version = "0-unstable-2025-07-30";
+    version = "0-unstable-2025-12-18";
     src = fetchFromGitHub {
       owner = "davidmh";
       repo = "cspell.nvim";
-      rev = "07d75238648ef99c0c5c05f4cfd83093d0a01dd4";
-      hash = "sha256-NueeXta+dYoRXTPmyj+V2NQf94fkWD9mBK9iUm3NqEk=";
+      rev = "5feecef8d109f5460c576596aba44a6253127aa4";
+      hash = "sha256-NTgIaEWqtubjFEfIrw8sKTjhNbnmJ1In0OcddRg5W0w=";
     };
     meta.homepage = "https://github.com/davidmh/cspell.nvim/";
     meta.hydraPlatforms = [ ];
@@ -4773,12 +4760,12 @@ final: prev: {
 
   easy-dotnet-nvim = buildVimPlugin {
     pname = "easy-dotnet.nvim";
-    version = "0-unstable-2025-12-15";
+    version = "0-unstable-2025-12-18";
     src = fetchFromGitHub {
       owner = "GustavEikaas";
       repo = "easy-dotnet.nvim";
-      rev = "05be49f6ff760fb1a5a9ff4ef4532265b692d3ee";
-      hash = "sha256-M49mjYyKaPoJFJtcRLIzJIy2DmVtgv9bczhP22fOurA=";
+      rev = "0578aa499b4d0dd19678516d553b28c89f39ef1d";
+      hash = "sha256-kiJ3rGXUnFgMm/Y6dMYqu693AxfY7R2D0QXkP+DfGrM=";
     };
     meta.homepage = "https://github.com/GustavEikaas/easy-dotnet.nvim/";
     meta.hydraPlatforms = [ ];
@@ -6038,12 +6025,12 @@ final: prev: {
 
   gruvbox-alabaster-nvim = buildVimPlugin {
     pname = "gruvbox-alabaster.nvim";
-    version = "0.1.1-unstable-2025-12-08";
+    version = "0.1.3-unstable-2025-12-19";
     src = fetchFromGitHub {
       owner = "Xoconoch";
       repo = "gruvbox-alabaster.nvim";
-      rev = "246822279aa2c23b9374c5aee8ee71dbc06d26e6";
-      hash = "sha256-H7prkThcl7pgjy9ergMCSL371qbV4E2LoaYOqpIguVA=";
+      rev = "548bca6e8077ff489493869a705ee1c445868107";
+      hash = "sha256-zocBGqqQOBtymRviN1Ptfj6QJ6UI60UqQ11Me4kn/VA=";
     };
     meta.homepage = "https://github.com/Xoconoch/gruvbox-alabaster.nvim/";
     meta.hydraPlatforms = [ ];
@@ -6103,12 +6090,12 @@ final: prev: {
 
   gruvbox-material-nvim = buildVimPlugin {
     pname = "gruvbox-material.nvim";
-    version = "1.7.0-unstable-2025-12-15";
+    version = "1.8.0-unstable-2025-12-16";
     src = fetchFromGitHub {
       owner = "f4z3r";
       repo = "gruvbox-material.nvim";
-      rev = "c99bcdc568844356dac05ec476097eea703a1f39";
-      hash = "sha256-DZR1o+U6RJ+YVTrJXq6TX541Ag5GgPjgGm+qqZ5L7hU=";
+      rev = "d8a0ce9c87bca4f988ac34211cc273533d620e18";
+      hash = "sha256-ihBOEnzsYZRyZkQMYW1baFotJ6YYIUWnVPheFK7bCoI=";
     };
     meta.homepage = "https://github.com/f4z3r/gruvbox-material.nvim/";
     meta.hydraPlatforms = [ ];
@@ -6142,12 +6129,12 @@ final: prev: {
 
   guard-nvim = buildVimPlugin {
     pname = "guard.nvim";
-    version = "2.6.0-unstable-2025-12-15";
+    version = "2.6.2-unstable-2025-12-16";
     src = fetchFromGitHub {
       owner = "nvimdev";
       repo = "guard.nvim";
-      rev = "047555e4e319efb6064a014ae5b98c80280a00d0";
-      hash = "sha256-r6Tn9wGkS3rd+wtjqdPNtzwDNy9gus1FplT40gAffPI=";
+      rev = "c1d2b668e0d1868e9be5757bb9aa278bc1f84c18";
+      hash = "sha256-WwYWYAsaeYE038T1FoVse4aiSOrFoIegIWWmFHLaMt0=";
     };
     meta.homepage = "https://github.com/nvimdev/guard.nvim/";
     meta.hydraPlatforms = [ ];
@@ -6560,12 +6547,12 @@ final: prev: {
 
   hover-nvim = buildVimPlugin {
     pname = "hover.nvim";
-    version = "0-unstable-2025-10-04";
+    version = "0-unstable-2025-12-12";
     src = fetchFromGitHub {
       owner = "lewis6991";
       repo = "hover.nvim";
-      rev = "3b49066e09e03e63be6d6f43ae2b8bcd58301f63";
-      hash = "sha256-rKYwxUWlfEdZk+UwepoJiK+l3NrZPDaUO4ArQle+1Hg=";
+      rev = "e61604205336d4461d2f910ecbb9f2ddc0b947a0";
+      hash = "sha256-TrBzF/jj4Q014Lhi/B9Bev+oTXTnh37lFltbdosNQ64=";
     };
     meta.homepage = "https://github.com/lewis6991/hover.nvim/";
     meta.hydraPlatforms = [ ];
@@ -6690,12 +6677,12 @@ final: prev: {
 
   img-clip-nvim = buildVimPlugin {
     pname = "img-clip.nvim";
-    version = "0.6.0-unstable-2025-12-04";
+    version = "0.6.0-unstable-2025-12-19";
     src = fetchFromGitHub {
       owner = "HakonHarnes";
       repo = "img-clip.nvim";
-      rev = "93fcf50924108262caec66b900077987dfcb7c7f";
-      hash = "sha256-k2yLqVnD4zGMwsOIfhUBmcocomQXuQ9afUdATPeDaN0=";
+      rev = "b6ddfb97b5600d99afe3452d707444afda658aca";
+      hash = "sha256-LDh5xzIqNrxeGY6+cnB923uSuo8/uEms4NUdFhSDmlg=";
     };
     meta.homepage = "https://github.com/HakonHarnes/img-clip.nvim/";
     meta.hydraPlatforms = [ ];
@@ -6742,12 +6729,12 @@ final: prev: {
 
   incline-nvim = buildVimPlugin {
     pname = "incline.nvim";
-    version = "0.1.0-unstable-2025-11-16";
+    version = "0.1.0-unstable-2025-12-18";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "incline.nvim";
-      rev = "6a3b0635bcd2490dbb1fa124217d41bf69ca0fa2";
-      hash = "sha256-4YMtnhm1DvywnfxD2D9POZLq+368AsBqbGk6OvNL8/0=";
+      rev = "8b54c59bcb23366645ae10edca6edfb9d3a0853e";
+      hash = "sha256-aOkmH3j1F6Hqxb7ug/fxlj/rhCzhzC8gORdJmetjhoQ=";
     };
     meta.homepage = "https://github.com/b0o/incline.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7068,12 +7055,12 @@ final: prev: {
 
   jule-nvim = buildVimPlugin {
     pname = "jule.nvim";
-    version = "0-unstable-2025-11-15";
+    version = "0-unstable-2025-12-18";
     src = fetchFromGitHub {
       owner = "julelang";
       repo = "jule.nvim";
-      rev = "eeedcd740989921e3d449da4befb567fca31406b";
-      hash = "sha256-VPu0Jf/1+brTUQLp0eyPy2IzvIXjZ9RJljQNPKbBFsU=";
+      rev = "73f0a305ae593a13f75d6564ca30e4dbd45722e4";
+      hash = "sha256-O6FW9Ftx7McwkI6R4r0tkDCk3FRye1LLNyn8Kva5KNo=";
     };
     meta.homepage = "https://github.com/julelang/jule.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7133,12 +7120,12 @@ final: prev: {
 
   kanso-nvim = buildVimPlugin {
     pname = "kanso.nvim";
-    version = "0-unstable-2025-11-05";
+    version = "0-unstable-2025-12-16";
     src = fetchFromGitHub {
       owner = "webhooked";
       repo = "kanso.nvim";
-      rev = "81041940f469fba3c9eb6efe32eb3174281806df";
-      hash = "sha256-4ADzAn571uqi8QZ0jAat5ljjf6V4oBbQE0DAcjF9le0=";
+      rev = "2aaecdc66e03f85b73ccad47cf2d837312d5bf6a";
+      hash = "sha256-cvSK18VAK7BGISELdXpv1jsFZZwdsjZIE1Wq/dgwI00=";
     };
     meta.homepage = "https://github.com/webhooked/kanso.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7250,12 +7237,12 @@ final: prev: {
 
   kulala-nvim = buildVimPlugin {
     pname = "kulala.nvim";
-    version = "5.3.3-unstable-2025-12-08";
+    version = "5.3.3-unstable-2025-12-16";
     src = fetchFromGitHub {
       owner = "mistweaverco";
       repo = "kulala.nvim";
-      rev = "b36aff673915391e415d4acc7c90ca6ca6891750";
-      hash = "sha256-AGHBvAihjJqKwzIierrcWPsKnw2lthGqEPNPcy5FsaM=";
+      rev = "9fc4831a116fb32b0fd420ed483f5102a873446a";
+      hash = "sha256-A5yNW1XLLoSmsT8/7qB+SGguE7IMmcwv6tnhbF6nb2Y=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/mistweaverco/kulala.nvim/";
@@ -7342,12 +7329,12 @@ final: prev: {
 
   lazy-nvim = buildVimPlugin {
     pname = "lazy.nvim";
-    version = "11.17.5-unstable-2025-11-06";
+    version = "11.17.5-unstable-2025-12-17";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "lazy.nvim";
-      rev = "85c7ff3711b730b4030d03144f6db6375044ae82";
-      hash = "sha256-h5404njTAfqMJFQ3MAr2PWSbV81eS4aIs0cxAXkT0EM=";
+      rev = "306a05526ada86a7b30af95c5cc81ffba93fef97";
+      hash = "sha256-5A4kducPwKb5fKX4oSUFvo898P0dqfsqqLxFaXBsbQY=";
     };
     meta.homepage = "https://github.com/folke/lazy.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7407,12 +7394,12 @@ final: prev: {
 
   lean-nvim = buildVimPlugin {
     pname = "lean.nvim";
-    version = "2025.10.1-unstable-2025-12-09";
+    version = "2025.10.1-unstable-2025-12-19";
     src = fetchFromGitHub {
       owner = "Julian";
       repo = "lean.nvim";
-      rev = "dc5daebd094fbb40c4c3f235eb045987874da02a";
-      hash = "sha256-/HeBEDz9pKpUskaDnWzBcJanYUKVvdXFJO7epJUsJA0=";
+      rev = "f567bd8241044c2ba1e1ab3ca655a43a16374b1b";
+      hash = "sha256-mq+KX2EpLipm/41V366YQP3Lhq33uRr2t7jhmIUkdLM=";
     };
     meta.homepage = "https://github.com/Julian/lean.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8279,12 +8266,12 @@ final: prev: {
 
   mason-lspconfig-nvim = buildVimPlugin {
     pname = "mason-lspconfig.nvim";
-    version = "2.1.0-unstable-2025-12-15";
+    version = "2.1.0-unstable-2025-12-19";
     src = fetchFromGitHub {
       owner = "mason-org";
       repo = "mason-lspconfig.nvim";
-      rev = "3b3571b4dadbcb464804466e9872e7246c316af7";
-      hash = "sha256-/zidUgZkISfpACESm+BOFVo2AqW/Pg3GDogiBAMZopk=";
+      rev = "bf9e7205192015dc48727744f21e09ac986664f9";
+      hash = "sha256-e1f6rRDa0PzFd2UEwi9Np5b/QBLLOiwmpiJ/ythf564=";
     };
     meta.homepage = "https://github.com/mason-org/mason-lspconfig.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8487,7 +8474,7 @@ final: prev: {
 
   mini-ai = buildVimPlugin {
     pname = "mini.ai";
-    version = "0.16.0-unstable-2025-11-20";
+    version = "0.17.0-unstable-2025-11-20";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.ai";
@@ -8500,7 +8487,7 @@ final: prev: {
 
   mini-align = buildVimPlugin {
     pname = "mini.align";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.align";
@@ -8513,7 +8500,7 @@ final: prev: {
 
   mini-animate = buildVimPlugin {
     pname = "mini.animate";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.animate";
@@ -8526,7 +8513,7 @@ final: prev: {
 
   mini-base16 = buildVimPlugin {
     pname = "mini.base16";
-    version = "0.16.0-unstable-2025-12-07";
+    version = "0.17.0-unstable-2025-12-07";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.base16";
@@ -8539,7 +8526,7 @@ final: prev: {
 
   mini-basics = buildVimPlugin {
     pname = "mini.basics";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.basics";
@@ -8552,7 +8539,7 @@ final: prev: {
 
   mini-bracketed = buildVimPlugin {
     pname = "mini.bracketed";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.bracketed";
@@ -8565,7 +8552,7 @@ final: prev: {
 
   mini-bufremove = buildVimPlugin {
     pname = "mini.bufremove";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.bufremove";
@@ -8578,7 +8565,7 @@ final: prev: {
 
   mini-clue = buildVimPlugin {
     pname = "mini.clue";
-    version = "0.16.0-unstable-2025-12-11";
+    version = "0.17.0-unstable-2025-12-11";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.clue";
@@ -8591,12 +8578,12 @@ final: prev: {
 
   mini-cmdline = buildVimPlugin {
     pname = "mini.cmdline";
-    version = "0-unstable-2025-12-11";
+    version = "0.17.0-unstable-2025-12-18";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.cmdline";
-      rev = "2dfa134199ba80aa4a55bc2601ad533e045d426e";
-      hash = "sha256-V8QFradm/KffEB0DOPxNLaPNAWojLQfKTDP+PYPzn3c=";
+      rev = "85159418d11c9cea48372502d40c2679afb4ddd6";
+      hash = "sha256-hSKegkJjAjzdRu/UCbhy2Ta5R1lPcpW4cORjJh0zkzw=";
     };
     meta.homepage = "https://github.com/nvim-mini/mini.cmdline/";
     meta.hydraPlatforms = [ ];
@@ -8604,7 +8591,7 @@ final: prev: {
 
   mini-colors = buildVimPlugin {
     pname = "mini.colors";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.colors";
@@ -8617,7 +8604,7 @@ final: prev: {
 
   mini-comment = buildVimPlugin {
     pname = "mini.comment";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.comment";
@@ -8630,7 +8617,7 @@ final: prev: {
 
   mini-completion = buildVimPlugin {
     pname = "mini.completion";
-    version = "0.16.0-unstable-2025-11-11";
+    version = "0.17.0-unstable-2025-11-11";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.completion";
@@ -8643,7 +8630,7 @@ final: prev: {
 
   mini-cursorword = buildVimPlugin {
     pname = "mini.cursorword";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.cursorword";
@@ -8656,7 +8643,7 @@ final: prev: {
 
   mini-deps = buildVimPlugin {
     pname = "mini.deps";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.deps";
@@ -8669,7 +8656,7 @@ final: prev: {
 
   mini-diff = buildVimPlugin {
     pname = "mini.diff";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.diff";
@@ -8682,7 +8669,7 @@ final: prev: {
 
   mini-doc = buildVimPlugin {
     pname = "mini.doc";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.doc";
@@ -8695,7 +8682,7 @@ final: prev: {
 
   mini-extra = buildVimPlugin {
     pname = "mini.extra";
-    version = "0.16.0-unstable-2025-11-14";
+    version = "0.17.0-unstable-2025-11-14";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.extra";
@@ -8708,7 +8695,7 @@ final: prev: {
 
   mini-files = buildVimPlugin {
     pname = "mini.files";
-    version = "0.16.0-unstable-2025-12-12";
+    version = "0.17.0-unstable-2025-12-12";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.files";
@@ -8721,7 +8708,7 @@ final: prev: {
 
   mini-fuzzy = buildVimPlugin {
     pname = "mini.fuzzy";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.fuzzy";
@@ -8734,7 +8721,7 @@ final: prev: {
 
   mini-git = buildVimPlugin {
     pname = "mini-git";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini-git";
@@ -8747,7 +8734,7 @@ final: prev: {
 
   mini-hipatterns = buildVimPlugin {
     pname = "mini.hipatterns";
-    version = "0.16.0-unstable-2025-11-07";
+    version = "0.17.0-unstable-2025-11-07";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.hipatterns";
@@ -8760,7 +8747,7 @@ final: prev: {
 
   mini-hues = buildVimPlugin {
     pname = "mini.hues";
-    version = "0.16.0-unstable-2025-12-07";
+    version = "0.17.0-unstable-2025-12-07";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.hues";
@@ -8773,7 +8760,7 @@ final: prev: {
 
   mini-icons = buildVimPlugin {
     pname = "mini.icons";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.icons";
@@ -8786,7 +8773,7 @@ final: prev: {
 
   mini-indentscope = buildVimPlugin {
     pname = "mini.indentscope";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.indentscope";
@@ -8799,7 +8786,7 @@ final: prev: {
 
   mini-jump = buildVimPlugin {
     pname = "mini.jump";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.jump";
@@ -8812,7 +8799,7 @@ final: prev: {
 
   mini-jump2d = buildVimPlugin {
     pname = "mini.jump2d";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.jump2d";
@@ -8825,7 +8812,7 @@ final: prev: {
 
   mini-keymap = buildVimPlugin {
     pname = "mini.keymap";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.keymap";
@@ -8838,7 +8825,7 @@ final: prev: {
 
   mini-map = buildVimPlugin {
     pname = "mini.map";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.map";
@@ -8851,7 +8838,7 @@ final: prev: {
 
   mini-misc = buildVimPlugin {
     pname = "mini.misc";
-    version = "0.16.0-unstable-2025-11-11";
+    version = "0.17.0-unstable-2025-11-11";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.misc";
@@ -8864,7 +8851,7 @@ final: prev: {
 
   mini-move = buildVimPlugin {
     pname = "mini.move";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.move";
@@ -8877,7 +8864,7 @@ final: prev: {
 
   mini-notify = buildVimPlugin {
     pname = "mini.notify";
-    version = "0.16.0-unstable-2025-12-11";
+    version = "0.17.0-unstable-2025-12-11";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.notify";
@@ -8890,12 +8877,12 @@ final: prev: {
 
   mini-nvim = buildVimPlugin {
     pname = "mini.nvim";
-    version = "0.16.0-unstable-2025-12-13";
+    version = "0.17.0-unstable-2025-12-19";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.nvim";
-      rev = "6bd3a01aaf7d248aea1b78aacdd5d44bffa002c1";
-      hash = "sha256-0Gvl6rKW+z64Rpd6DL0vX23QJPsnVRSTRwVu3xse5xE=";
+      rev = "7d57454e8e4c62592badfffef67032db383f3c51";
+      hash = "sha256-n06vM87qA3fIXYJInaFM4r9TBJNZrSguAG2cJGOVS9A=";
     };
     meta.homepage = "https://github.com/nvim-mini/mini.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8903,7 +8890,7 @@ final: prev: {
 
   mini-operators = buildVimPlugin {
     pname = "mini.operators";
-    version = "0.16.0-unstable-2025-12-12";
+    version = "0.17.0-unstable-2025-12-12";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.operators";
@@ -8916,7 +8903,7 @@ final: prev: {
 
   mini-pairs = buildVimPlugin {
     pname = "mini.pairs";
-    version = "0.16.0-unstable-2025-12-12";
+    version = "0.17.0-unstable-2025-12-12";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.pairs";
@@ -8929,7 +8916,7 @@ final: prev: {
 
   mini-pick = buildVimPlugin {
     pname = "mini.pick";
-    version = "0.16.0-unstable-2025-12-12";
+    version = "0.17.0-unstable-2025-12-12";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.pick";
@@ -8942,7 +8929,7 @@ final: prev: {
 
   mini-sessions = buildVimPlugin {
     pname = "mini.sessions";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.sessions";
@@ -8955,7 +8942,7 @@ final: prev: {
 
   mini-snippets = buildVimPlugin {
     pname = "mini.snippets";
-    version = "0.16.0-unstable-2025-11-17";
+    version = "0.17.0-unstable-2025-11-17";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.snippets";
@@ -8968,7 +8955,7 @@ final: prev: {
 
   mini-splitjoin = buildVimPlugin {
     pname = "mini.splitjoin";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.splitjoin";
@@ -8981,7 +8968,7 @@ final: prev: {
 
   mini-starter = buildVimPlugin {
     pname = "mini.starter";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.starter";
@@ -8994,7 +8981,7 @@ final: prev: {
 
   mini-statusline = buildVimPlugin {
     pname = "mini.statusline";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.statusline";
@@ -9007,7 +8994,7 @@ final: prev: {
 
   mini-surround = buildVimPlugin {
     pname = "mini.surround";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.surround";
@@ -9020,7 +9007,7 @@ final: prev: {
 
   mini-tabline = buildVimPlugin {
     pname = "mini.tabline";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.tabline";
@@ -9033,7 +9020,7 @@ final: prev: {
 
   mini-trailspace = buildVimPlugin {
     pname = "mini.trailspace";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.trailspace";
@@ -9046,7 +9033,7 @@ final: prev: {
 
   mini-visits = buildVimPlugin {
     pname = "mini.visits";
-    version = "0.16.0-unstable-2025-11-03";
+    version = "0.17.0-unstable-2025-11-03";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.visits";
@@ -9072,12 +9059,12 @@ final: prev: {
 
   minuet-ai-nvim = buildVimPlugin {
     pname = "minuet-ai.nvim";
-    version = "0.8.0-unstable-2025-12-15";
+    version = "0.8.0-unstable-2025-12-17";
     src = fetchFromGitHub {
       owner = "milanglacier";
       repo = "minuet-ai.nvim";
-      rev = "7522a2cfed5797974c72d3f10f48c51e0a6778e3";
-      hash = "sha256-KRDgdoNrgWtfqhMWUytdV6U2EGZsj4paxOwKgMBVSQM=";
+      rev = "fc483f1e8afdbb6dbe9c8cb1b00d51f8f9c8f7f1";
+      hash = "sha256-67I90jl9PTOe2BOCjALl6a83Fq6EVIoUzqan32Ey+E0=";
     };
     meta.homepage = "https://github.com/milanglacier/minuet-ai.nvim/";
     meta.hydraPlatforms = [ ];
@@ -9553,12 +9540,12 @@ final: prev: {
 
   neo-tree-nvim = buildVimPlugin {
     pname = "neo-tree.nvim";
-    version = "3.38.0-unstable-2025-12-08";
+    version = "3.38.0-unstable-2025-12-19";
     src = fetchFromGitHub {
       owner = "nvim-neo-tree";
       repo = "neo-tree.nvim";
-      rev = "7a6f14c6edde0921333005cd738309b70138964b";
-      hash = "sha256-GWRBBYyoYaUuOlrOFy3SNgnH/iJz6rQ3WNThOKbV8go=";
+      rev = "740101f43da78e6507792f0d3fe7c542c5daac13";
+      hash = "sha256-/jEC/7a02OajrjkHhssX1FUQBvFH9VWJseDO7t4OcPc=";
     };
     meta.homepage = "https://github.com/nvim-neo-tree/neo-tree.nvim/";
     meta.hydraPlatforms = [ ];
@@ -9579,12 +9566,12 @@ final: prev: {
 
   neoconf-nvim = buildVimPlugin {
     pname = "neoconf.nvim";
-    version = "1.4.0-unstable-2025-12-16";
+    version = "1.4.0-unstable-2025-12-19";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "neoconf.nvim";
-      rev = "f7ccc9434a943991725759c1590da28ee4a903c0";
-      hash = "sha256-5dEV6Ihc0cL3gvDQCyZWjoTIFHTfWArNcQ2bLuyXuFE=";
+      rev = "73896d5e3b006259e44acc29b1404bb3c58721fa";
+      hash = "sha256-o7sr3k0N7e8z2jvj9/UpKrVb5rkCN9nBOSyYEAhk8XA=";
     };
     meta.homepage = "https://github.com/folke/neoconf.nvim/";
     meta.hydraPlatforms = [ ];
@@ -9985,12 +9972,12 @@ final: prev: {
 
   neotest-java = buildVimPlugin {
     pname = "neotest-java";
-    version = "0.22.7-unstable-2025-12-08";
+    version = "0.22.7-unstable-2025-12-19";
     src = fetchFromGitHub {
       owner = "rcasia";
       repo = "neotest-java";
-      rev = "bf3f0f9dc972e36c86798208c205c6a575b72f4b";
-      hash = "sha256-IcFZuyhOWLv6I5fU6nqq9IFCHfT72O8JfAFJX0TEM8A=";
+      rev = "171317247ff242abf61db1e8939099113c4337b2";
+      hash = "sha256-7yoqUioxn9WJcGOrpIlfT/YtJd+EDAoR2YWee/HHqmI=";
     };
     meta.homepage = "https://github.com/rcasia/neotest-java/";
     meta.hydraPlatforms = [ ];
@@ -10466,12 +10453,12 @@ final: prev: {
 
   nlsp-settings-nvim = buildVimPlugin {
     pname = "nlsp-settings.nvim";
-    version = "0-unstable-2025-12-15";
+    version = "0-unstable-2025-12-19";
     src = fetchFromGitHub {
       owner = "tamago324";
       repo = "nlsp-settings.nvim";
-      rev = "090e0d85f573ff22483d1d57608ce732c9a4329f";
-      hash = "sha256-KUv4zgb7wy6+WyIvMuqWp94Lu4YhkQuNBW+9HSXAh7g=";
+      rev = "ced4f635eb60e2e0e41a92da035a5b93a8192517";
+      hash = "sha256-eINlYOhCVx8g8ha+QB4qaMJxqiOswmXULmenfpktfQY=";
     };
     meta.homepage = "https://github.com/tamago324/nlsp-settings.nvim/";
     meta.hydraPlatforms = [ ];
@@ -10661,12 +10648,12 @@ final: prev: {
 
   nvchad-ui = buildVimPlugin {
     pname = "nvchad-ui";
-    version = "0-unstable-2025-10-25";
+    version = "0-unstable-2025-12-18";
     src = fetchFromGitHub {
       owner = "nvchad";
       repo = "ui";
-      rev = "bea2af0a76c1098fac0988ad296aa028cad2a333";
-      hash = "sha256-LbMkrmOrEFC5eqwy08k59eFS6bMYaNOr2c1WUkbHZDs=";
+      rev = "eae966484937c9ef2b5e3f465fd9587464dc277c";
+      hash = "sha256-iigIzz1D0V/6Ca1Bl4/ReUV1FhyI7KqyxCJivc95Iqs=";
     };
     meta.homepage = "https://github.com/nvchad/ui/";
     meta.hydraPlatforms = [ ];
@@ -10713,12 +10700,12 @@ final: prev: {
 
   nvim-autopairs = buildVimPlugin {
     pname = "nvim-autopairs";
-    version = "0.10.0-unstable-2025-12-09";
+    version = "0.10.0-unstable-2025-12-18";
     src = fetchFromGitHub {
       owner = "windwp";
       repo = "nvim-autopairs";
-      rev = "d9e44e54384e5b0f3536339c65484f2e41b528e3";
-      hash = "sha256-AHQp8586DmM7ukhSYhMF1jxkQsiqG6SOpHXZHrvZDL0=";
+      rev = "c2a0dd0d931d0fb07665e1fedb1ea688da3b80b4";
+      hash = "sha256-8k/vGYktoFBX3kjOyn+VR49xmhFhNZbkaI8UmbPSYF4=";
     };
     meta.homepage = "https://github.com/windwp/nvim-autopairs/";
     meta.hydraPlatforms = [ ];
@@ -10999,12 +10986,12 @@ final: prev: {
 
   nvim-dap-view = buildVimPlugin {
     pname = "nvim-dap-view";
-    version = "0-unstable-2025-11-21";
+    version = "0-unstable-2025-12-19";
     src = fetchFromGitHub {
       owner = "igorlfs";
       repo = "nvim-dap-view";
-      rev = "25ffcf3a6d8d44b6275dac9d5ff9b1f9485907d9";
-      hash = "sha256-p/p9Y04h7adCddQBuumE7QgJfdIP4MbdiUpM/syLFa4=";
+      rev = "3508566d29a1c27429f3a91d6a940c205d5d22a1";
+      hash = "sha256-8ftjoOsDkIskvnUfz4x6I5IbVcpSVyBg3gJ54pSwxNo=";
     };
     meta.homepage = "https://github.com/igorlfs/nvim-dap-view/";
     meta.hydraPlatforms = [ ];
@@ -11116,12 +11103,12 @@ final: prev: {
 
   nvim-genghis = buildVimPlugin {
     pname = "nvim-genghis";
-    version = "0-unstable-2025-12-15";
+    version = "0-unstable-2025-12-19";
     src = fetchFromGitHub {
       owner = "chrisgrieser";
       repo = "nvim-genghis";
-      rev = "4ea1bd29f002dac83a0c3c21f7fa3cdef1976f08";
-      hash = "sha256-LsyjWLnQCa466bhaYYyTsAMOOuofTh081glzK3cBV/w=";
+      rev = "9fd81c5d18d6f1d28ed11a2ca73ee5848c1af6e4";
+      hash = "sha256-EJmFkeprZ7drZ+77ERyl0p9txMLGNpfsHx9NNPdLCjo=";
     };
     meta.homepage = "https://github.com/chrisgrieser/nvim-genghis/";
     meta.hydraPlatforms = [ ];
@@ -11140,19 +11127,6 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
-  nvim-gps = buildVimPlugin {
-    pname = "nvim-gps";
-    version = "0-unstable-2022-07-05";
-    src = fetchFromGitHub {
-      owner = "smiteshp";
-      repo = "nvim-gps";
-      rev = "f4734dff6fc2f33b5fd13412e56c4fce06650a74";
-      hash = "sha256-o0pgk0IyeWmb4DOqlrpsWWl//E8geSUfoT06754Fz0k=";
-    };
-    meta.homepage = "https://github.com/smiteshp/nvim-gps/";
-    meta.hydraPlatforms = [ ];
-  };
-
   nvim-highlight-colors = buildVimPlugin {
     pname = "nvim-highlight-colors";
     version = "0-unstable-2025-09-06";
@@ -11376,12 +11350,12 @@ final: prev: {
 
   nvim-lint = buildVimPlugin {
     pname = "nvim-lint";
-    version = "0-unstable-2025-12-13";
+    version = "0-unstable-2025-12-19";
     src = fetchFromGitHub {
       owner = "mfussenegger";
       repo = "nvim-lint";
-      rev = "ae64d6466ed92b68353122d920e314ff2c8dd0a8";
-      hash = "sha256-kXQxjGjJRhem78lL9dHzGroVlniRAmglCP58GizO25c=";
+      rev = "7a64f4067065c16a355d40d0d599b8ca6b25de6d";
+      hash = "sha256-ysIoJ8uMAHu/OCemQ3yUYMhKIVnSDLQCvJH0SaGIOK4=";
     };
     meta.homepage = "https://github.com/mfussenegger/nvim-lint/";
     meta.hydraPlatforms = [ ];
@@ -11428,12 +11402,12 @@ final: prev: {
 
   nvim-lspconfig = buildVimPlugin {
     pname = "nvim-lspconfig";
-    version = "2.5.0-unstable-2025-12-15";
+    version = "2.5.0-unstable-2025-12-17";
     src = fetchFromGitHub {
       owner = "neovim";
       repo = "nvim-lspconfig";
-      rev = "ad95655ec5d13ff7c728d731eb9fd39f34395a03";
-      hash = "sha256-Ktgphl9WlgUa437xdp2cew6N4uXOqZtXiNa74y8EwSY=";
+      rev = "c4f67bf85b01a57e3c130352c0a0e453ab8cd5b9";
+      hash = "sha256-v+vxukv23NbhucNw4ylvWCkHRgXKB7qpUJI4wdnJpdw=";
     };
     meta.homepage = "https://github.com/neovim/nvim-lspconfig/";
     meta.hydraPlatforms = [ ];
@@ -11610,12 +11584,12 @@ final: prev: {
 
   nvim-origami = buildVimPlugin {
     pname = "nvim-origami";
-    version = "1.9-unstable-2025-12-15";
+    version = "1.9-unstable-2025-12-18";
     src = fetchFromGitHub {
       owner = "chrisgrieser";
       repo = "nvim-origami";
-      rev = "ff30f97a2d6453d22172fd82b523a0a0bae5841e";
-      hash = "sha256-ulavk6i/k/ThBVI6zHPGeYQsljLRGq9UcLlUwqTM9xk=";
+      rev = "d12ae97202db14c7723a2e522d0e1bd0106b0a8a";
+      hash = "sha256-oqVMOKE1BHHa5qlYktPDbnkyQeb6dkVsKS4Dk2pWHO8=";
     };
     meta.homepage = "https://github.com/chrisgrieser/nvim-origami/";
     meta.hydraPlatforms = [ ];
@@ -11727,12 +11701,12 @@ final: prev: {
 
   nvim-rip-substitute = buildVimPlugin {
     pname = "nvim-rip-substitute";
-    version = "0-unstable-2025-12-15";
+    version = "0-unstable-2025-12-17";
     src = fetchFromGitHub {
       owner = "chrisgrieser";
       repo = "nvim-rip-substitute";
-      rev = "2bb104d735c7ea7e3b555112c40c1824a626e15b";
-      hash = "sha256-0u/5gYNFwRYTgjV63F920Nyp4wsixaIHdQIKhxXVMyc=";
+      rev = "3023802f8d00091f8b6b02f8aa1aa96c392c9583";
+      hash = "sha256-ZWCYaG9ptHH0Ep7qyr6CKucEt859Tl/LBYkF52fLS0o=";
     };
     meta.homepage = "https://github.com/chrisgrieser/nvim-rip-substitute/";
     meta.hydraPlatforms = [ ];
@@ -11740,12 +11714,12 @@ final: prev: {
 
   nvim-scissors = buildVimPlugin {
     pname = "nvim-scissors";
-    version = "0-unstable-2025-12-15";
+    version = "0-unstable-2025-12-17";
     src = fetchFromGitHub {
       owner = "chrisgrieser";
       repo = "nvim-scissors";
-      rev = "30db53ee8f7c1dc22fc569b9fa5de94ab120631b";
-      hash = "sha256-mEsxc/1jTQwi9xLLAdO4z6XQ+DpXoFOlFmzr3kHd1rs=";
+      rev = "94f8e5cf6b7e7121f0fa91caaaa1c4cff6dd7f52";
+      hash = "sha256-x5AhdFFHi1uFi9BxBcJJjPm4YsD3Eznx1DT2YQj+oRA=";
     };
     meta.homepage = "https://github.com/chrisgrieser/nvim-scissors/";
     meta.hydraPlatforms = [ ];
@@ -12286,12 +12260,12 @@ final: prev: {
 
   obsidian-nvim = buildVimPlugin {
     pname = "obsidian.nvim";
-    version = "3.14.7-unstable-2025-12-15";
+    version = "3.14.8-unstable-2025-12-17";
     src = fetchFromGitHub {
       owner = "obsidian-nvim";
       repo = "obsidian.nvim";
-      rev = "ecc7884fbfb8c1ee91ea5e346424040a01a8dece";
-      hash = "sha256-tajK7sBcvvZt0WPBXYLNTR7KGchw9SHc85/xmLu4ADQ=";
+      rev = "6c16b5ace855338425af6b3175f8ae7b230290be";
+      hash = "sha256-20/J2CNCpRNmmx28b+ZhIT+dHP+iTeeYr7GA/2coFQE=";
     };
     meta.homepage = "https://github.com/obsidian-nvim/obsidian.nvim/";
     meta.hydraPlatforms = [ ];
@@ -12325,12 +12299,12 @@ final: prev: {
 
   octo-nvim = buildVimPlugin {
     pname = "octo.nvim";
-    version = "0-unstable-2025-12-15";
+    version = "0-unstable-2025-12-18";
     src = fetchFromGitHub {
       owner = "pwntester";
       repo = "octo.nvim";
-      rev = "a834e0bd6268746e4c1f49c95180777d152c9d87";
-      hash = "sha256-/BZ9+sC79X0H+cYsGB6k2wGkdHsdYqw6wOxZ9KfFric=";
+      rev = "09ff70efd885fe1cdf62505dce3a9bc6baeb85e1";
+      hash = "sha256-DB+itnonBA9HVP+4LTjQdXpPxo/GpUSjmNHgUVaOq3w=";
     };
     meta.homepage = "https://github.com/pwntester/octo.nvim/";
     meta.hydraPlatforms = [ ];
@@ -12559,12 +12533,12 @@ final: prev: {
 
   opencode-nvim = buildVimPlugin {
     pname = "opencode.nvim";
-    version = "0-unstable-2025-12-15";
+    version = "0-unstable-2025-12-18";
     src = fetchFromGitHub {
       owner = "NickvanDyke";
       repo = "opencode.nvim";
-      rev = "39a246b597d6050ca319142b5af5a8b81c74e7d9";
-      hash = "sha256-h/Zttho/grrpmcklld15NNGf+3epqLg8RmmRW8eApSo=";
+      rev = "bc42d98c8efb23022d32fde878b0c07018eb73a8";
+      hash = "sha256-exkPf3s+E3DxbQrswcnlVBYtd11TBNmTV8KSz/lcvAI=";
     };
     meta.homepage = "https://github.com/NickvanDyke/opencode.nvim/";
     meta.hydraPlatforms = [ ];
@@ -13000,19 +12974,6 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
-  playground = buildVimPlugin {
-    pname = "playground";
-    version = "0-unstable-2023-09-15";
-    src = fetchFromGitHub {
-      owner = "nvim-treesitter";
-      repo = "playground";
-      rev = "ba48c6a62a280eefb7c85725b0915e021a1a0749";
-      hash = "sha256-gOQr61Y3bVa6EAb0P924X9SJmg9lOmGiLcFTMdgu8u0=";
-    };
-    meta.homepage = "https://github.com/nvim-treesitter/playground/";
-    meta.hydraPlatforms = [ ];
-  };
-
   poimandres-nvim = buildVimPlugin {
     pname = "poimandres.nvim";
     version = "0.6.0-unstable-2024-10-19";
@@ -13576,12 +13537,12 @@ final: prev: {
 
   render-markdown-nvim = buildVimPlugin {
     pname = "render-markdown.nvim";
-    version = "8.10.0-unstable-2025-12-15";
+    version = "8.10.0-unstable-2025-12-16";
     src = fetchFromGitHub {
       owner = "MeanderingProgrammer";
       repo = "render-markdown.nvim";
-      rev = "686af1e08c47a72e1f969ba2b40a424446d882cf";
-      hash = "sha256-0SOv/Jec2qb4zOfiuIP5dyXp1bz+N3BlbvG3Iu2fDU8=";
+      rev = "07d088bf8bdadd159eb807b90eaee86a4778383f";
+      hash = "sha256-A7pm8sBQWsZl3Kc7JBh3gBUyKb6GfJ5J0zfn3mSGjKs=";
     };
     meta.homepage = "https://github.com/MeanderingProgrammer/render-markdown.nvim/";
     meta.hydraPlatforms = [ ];
@@ -13707,12 +13668,12 @@ final: prev: {
 
   roslyn-nvim = buildVimPlugin {
     pname = "roslyn.nvim";
-    version = "0-unstable-2025-12-12";
+    version = "0-unstable-2025-12-16";
     src = fetchFromGitHub {
       owner = "seblyng";
       repo = "roslyn.nvim";
-      rev = "548d98036ac7f0a11f60e699aa020639fff1c57b";
-      hash = "sha256-s8WvWcPI4CIL9BETBH8VO9Q8Xu2CMTr83OVR2BBgi+I=";
+      rev = "4deb46ce892c279d3183661342c93aa2ec9716c6";
+      hash = "sha256-HyFCP8dyQ8Ak/kheO7uykuhxbI2tL2lAIb7aXVq+vJY=";
     };
     meta.homepage = "https://github.com/seblyng/roslyn.nvim/";
     meta.hydraPlatforms = [ ];
@@ -13824,12 +13785,12 @@ final: prev: {
 
   satellite-nvim = buildVimPlugin {
     pname = "satellite.nvim";
-    version = "1.0.0-unstable-2025-09-18";
+    version = "1.0.0-unstable-2025-12-18";
     src = fetchFromGitHub {
       owner = "lewis6991";
       repo = "satellite.nvim";
-      rev = "7c2e5a4064abb0066a0bf157e7a137f1bcdeace2";
-      hash = "sha256-Xv++rrZEQUlDL6hdQiA8JiTUlWD2S8zw2nSDqEC02LQ=";
+      rev = "d6c681e3b01e45a899eae5569d0cf08849479683";
+      hash = "sha256-qkxMXDEl6ou92JDJpyac4wpjKhLp38GWL+WX8r+d7uA=";
     };
     meta.homepage = "https://github.com/lewis6991/satellite.nvim/";
     meta.hydraPlatforms = [ ];
@@ -14761,19 +14722,6 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
-  syntax-tree-surfer = buildVimPlugin {
-    pname = "syntax-tree-surfer";
-    version = "0-unstable-2023-10-06";
-    src = fetchFromGitHub {
-      owner = "ziontee113";
-      repo = "syntax-tree-surfer";
-      rev = "732ea6d0f868bcccd2f526be73afa46997d5a2fb";
-      hash = "sha256-jYVNw+2ZlJl5EaGZ0EfjInHOtQHlL6FYGAXZgXu983Q=";
-    };
-    meta.homepage = "https://github.com/ziontee113/syntax-tree-surfer/";
-    meta.hydraPlatforms = [ ];
-  };
-
   tabby-nvim = buildVimPlugin {
     pname = "tabby.nvim";
     version = "2.8.0-unstable-2025-05-23";
@@ -15992,12 +15940,12 @@ final: prev: {
 
   tsc-nvim = buildVimPlugin {
     pname = "tsc.nvim";
-    version = "2.9.0-unstable-2025-11-12";
+    version = "2.9.0-unstable-2025-12-19";
     src = fetchFromGitHub {
       owner = "dmmulroy";
       repo = "tsc.nvim";
-      rev = "e4773833726beec2e8a8e11f0b21613b5472b97b";
-      hash = "sha256-R8iMrKepiOGuStj93SZ67EIAwlicoUvHKJI8qKzimh4=";
+      rev = "eecf551d69bf683603c77bd31a031873261d0147";
+      hash = "sha256-NpOjtpW6J9tZpEjr4RWvSM2iHxaJ9fGENVY3I2vLDdU=";
     };
     meta.homepage = "https://github.com/dmmulroy/tsc.nvim/";
     meta.hydraPlatforms = [ ];
@@ -16135,12 +16083,12 @@ final: prev: {
 
   typst-vim = buildVimPlugin {
     pname = "typst.vim";
-    version = "0-unstable-2025-10-30";
+    version = "0-unstable-2025-12-17";
     src = fetchFromGitHub {
       owner = "kaarmu";
       repo = "typst.vim";
-      rev = "235e0423ab8b1ec83a29d8b1a45cfbd6c0296382";
-      hash = "sha256-2FZnhkp2pN8axzrwsFy0p28vQTmmPs0eyf2j0ojovnk=";
+      rev = "1d5436c0f55490893892441c0eca55e6cdf4916c";
+      hash = "sha256-qKY+tE7zCP7UNUeeesGGS5zJ9nudCJiQosLaI/TtD08=";
     };
     meta.homepage = "https://github.com/kaarmu/typst.vim/";
     meta.hydraPlatforms = [ ];
@@ -16213,12 +16161,12 @@ final: prev: {
 
   unified-nvim = buildVimPlugin {
     pname = "unified.nvim";
-    version = "0.0.2-unstable-2025-11-06";
+    version = "0.0.2-unstable-2025-12-17";
     src = fetchFromGitHub {
       owner = "axkirillov";
       repo = "unified.nvim";
-      rev = "6442680a541cd0fa8290b7b8894a61eeae4b2e26";
-      hash = "sha256-+YwRgcJZyCxCTHNgUENWhinm4KOJNVgQypZ0bESsL/Q=";
+      rev = "dba480fc448f578bf4ff11989ae4abfcdb84ff39";
+      hash = "sha256-+3swcw2rkg82bWP/0+0I97ZMnJeoxOX11AZtaob0VS8=";
     };
     meta.homepage = "https://github.com/axkirillov/unified.nvim/";
     meta.hydraPlatforms = [ ];
@@ -16252,12 +16200,12 @@ final: prev: {
 
   unison = buildVimPlugin {
     pname = "unison";
-    version = "0-unstable-2025-12-14";
+    version = "0-unstable-2025-12-18";
     src = fetchFromGitHub {
       owner = "unisonweb";
       repo = "unison";
-      rev = "51ef936619de19b5ccbc6ce2c9d67ff073d471ae";
-      hash = "sha256-Oy9FPF0k221wB+V7tX1bDX7ajh4PWe/z6iSCDQDLRd4=";
+      rev = "a6527ab2de645fdb42572717401428db75335d8a";
+      hash = "sha256-FC3y5pqn+YUuTD3C6mm+09AKcBdMIGodxi9wWlKzHu0=";
     };
     meta.homepage = "https://github.com/unisonweb/unison/";
     meta.hydraPlatforms = [ ];
@@ -16356,12 +16304,12 @@ final: prev: {
 
   vague-nvim = buildVimPlugin {
     pname = "vague.nvim";
-    version = "1.5.0-unstable-2025-12-15";
+    version = "1.6.0-unstable-2025-12-19";
     src = fetchFromGitHub {
       owner = "vague-theme";
       repo = "vague.nvim";
-      rev = "eee599e434d958b7d0890f8b4a0e5fe6ab5d3a0b";
-      hash = "sha256-Zudl/T2HYzmUu6399LFLnjbDRfw50EU+OT3VTomHc7E=";
+      rev = "fcc283576764474ccfbbcca240797d5d7f4d8a78";
+      hash = "sha256-upqvTAnmJBAIoyzGxv+hq04dvS5wv3bjkbx2pWLCp+s=";
     };
     meta.homepage = "https://github.com/vague-theme/vague.nvim/";
     meta.hydraPlatforms = [ ];
@@ -21142,12 +21090,12 @@ final: prev: {
 
   vim-spirv = buildVimPlugin {
     pname = "vim-spirv";
-    version = "0.5.2-unstable-2025-11-13";
+    version = "0.5.2-unstable-2025-12-17";
     src = fetchFromGitHub {
       owner = "kbenzie";
       repo = "vim-spirv";
-      rev = "457da57f5f557457abbff291506d3e2a0b6f955f";
-      hash = "sha256-164C2hAbDs3qrIiLC5Z680oyWqmgihWxK4BeqvL/4b0=";
+      rev = "38ce902d638e128ba41c8ed37c2c6cf6b20c84fd";
+      hash = "sha256-P0s8jwg+7tf3V8hoC8S/4x2mTs/OXgSsWXuSTWXVyVM=";
     };
     meta.homepage = "https://github.com/kbenzie/vim-spirv/";
     meta.hydraPlatforms = [ ];
@@ -21416,12 +21364,12 @@ final: prev: {
 
   vim-test = buildVimPlugin {
     pname = "vim-test";
-    version = "2.1.0-unstable-2025-12-01";
+    version = "2.1.0-unstable-2025-12-19";
     src = fetchFromGitHub {
       owner = "vim-test";
       repo = "vim-test";
-      rev = "1eeb12774a0f251571700ccf68da27789b2f0852";
-      hash = "sha256-sI4DYeQgOsvHv4OgZD3xKctpDxlYVFIzVcjzXZVZgMo=";
+      rev = "aa619692ff48a3cf3e6bdb893765039488d4e5f3";
+      hash = "sha256-It6u/WVH+eY6OOgb9B8TojjcIYKWj1tQRq0YOcNMMII=";
     };
     meta.homepage = "https://github.com/vim-test/vim-test/";
     meta.hydraPlatforms = [ ];
@@ -22249,12 +22197,12 @@ final: prev: {
 
   vimtex = buildVimPlugin {
     pname = "vimtex";
-    version = "2.17-unstable-2025-12-07";
+    version = "2.17-unstable-2025-12-17";
     src = fetchFromGitHub {
       owner = "lervag";
       repo = "vimtex";
-      rev = "6e1229e23c3bbe93487ef62458b1241a2d8ff6af";
-      hash = "sha256-59xJy6yFIBqV64ScLI6zMZTS6bAhhaWhdFosw2NRezg=";
+      rev = "aed184681f177ae6071e56cd7a2b9441261fca52";
+      hash = "sha256-HMM65aMARC6rVtUXf+iOUSPlJybBz6Ad2J+Xhw3VIng=";
     };
     meta.homepage = "https://github.com/lervag/vimtex/";
     meta.hydraPlatforms = [ ];
@@ -22379,12 +22327,12 @@ final: prev: {
 
   vscode-diff-nvim = buildVimPlugin {
     pname = "vscode-diff.nvim";
-    version = "2.0.0-next.9-unstable-2025-12-15";
+    version = "2.0.0-next.16-unstable-2025-12-19";
     src = fetchFromGitHub {
       owner = "esmuellert";
       repo = "vscode-diff.nvim";
-      rev = "6475f9164aceafbe156fd66374f85d0f23aea254";
-      hash = "sha256-oDwhZ1PAffiRdpHfrtdg9i59+e7hpCLiRw4O7BZUQ94=";
+      rev = "24fd73d889f2d71a467d65db03a01f4ca1255dca";
+      hash = "sha256-ci7j9gCWwIyX7QYMB9G/yQK4oF3FLkC2WQVQpQH/dYY=";
     };
     meta.homepage = "https://github.com/esmuellert/vscode-diff.nvim/";
     meta.hydraPlatforms = [ ];
@@ -22822,12 +22770,12 @@ final: prev: {
 
   yazi-nvim = buildVimPlugin {
     pname = "yazi.nvim";
-    version = "13.1.0-unstable-2025-12-16";
+    version = "13.1.0-unstable-2025-12-19";
     src = fetchFromGitHub {
       owner = "mikavilpas";
       repo = "yazi.nvim";
-      rev = "d0c8418799787766fef9e415e82533e3fa8a28dc";
-      hash = "sha256-lKGFC+4jQGyEZNo7dZJ1/xeqZncE03MWR+K0YzhFc5M=";
+      rev = "275c195596c857955f4627a8b48b68144d79478f";
+      hash = "sha256-Te6XeTCjWu3yXouSHxz5KXk4Pv21f00170xX2jLTWwE=";
     };
     meta.homepage = "https://github.com/mikavilpas/yazi.nvim/";
     meta.hydraPlatforms = [ ];
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 87a7a91ac9c3..d3df21156570 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3612,10 +3612,10 @@ assertNoAdditions {
   };
 
   tsc-nvim = super.tsc-nvim.overrideAttrs {
-    patches = [ ./patches/tsc.nvim/fix-path.patch ];
-
     postPatch = ''
-      substituteInPlace lua/tsc/utils.lua --replace-fail '@tsc@' ${typescript}/bin/tsc
+      substituteInPlace lua/tsc/utils.lua --replace-fail \
+      'bin_name = bin_name or "tsc"' \
+      'bin_name = bin_name or "${typescript}/bin/tsc"'
     '';
 
     # Unit test
diff --git a/pkgs/applications/editors/vim/plugins/patches/tsc.nvim/fix-path.patch b/pkgs/applications/editors/vim/plugins/patches/tsc.nvim/fix-path.patch
deleted file mode 100644
index a311d42e4b7d..000000000000
--- a/pkgs/applications/editors/vim/plugins/patches/tsc.nvim/fix-path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/lua/tsc/utils.lua b/lua/tsc/utils.lua
-index 6433bcb..75760f9 100644
---- a/lua/tsc/utils.lua
-+++ b/lua/tsc/utils.lua
-@@ -16,7 +16,7 @@ M.find_tsc_bin = function()
-     return node_modules_tsc_binary
-   end
- 
--  return "tsc"
-+  return "@tsc@"
- end
- 
- --- @param run_mono_repo boolean
