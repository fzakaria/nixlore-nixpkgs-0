From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] vimPlugins: update on 2026-04-19
Date: Thu, 16 Apr 2026 02:42:19 +0000
Message-ID: <510468.patch.0e71eb988193@nixpkgs.nixlore.dev>
In-Reply-To: <510468@nixpkgs.nixlore.dev>
References: <510468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510468/commits/0e71eb9881936f7e70ce41739b9558b71dbb14c1
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 1276 ++++++++---------
 .../editors/vim/plugins/overrides.nix         |   33 +-
 2 files changed, 668 insertions(+), 641 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index ca846fd65b1c..43c68227e7c7 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -22,11 +22,11 @@ final: prev: {
 
   BufOnly-vim = buildVimPlugin {
     pname = "BufOnly.vim";
-    version = "0.1-unstable-2010-10-18";
+    version = "0.1";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "BufOnly.vim";
-      rev = "43dd92303979bdb234a3cb2f5662847f7a3affe7";
+      tag = "0.1";
       hash = "sha256-tLE5P3s38cnvVaQAEq9CwAiy70Imqh9oA6rKvjdWd78=";
     };
     meta.homepage = "https://github.com/vim-scripts/BufOnly.vim/";
@@ -61,11 +61,11 @@ final: prev: {
 
   Colour-Sampler-Pack = buildVimPlugin {
     pname = "Colour-Sampler-Pack";
-    version = "2012.10.28-unstable-2012-11-30";
+    version = "2012.10.28";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "Colour-Sampler-Pack";
-      rev = "05cded87b2ef29aaa9e930230bb88e23abff4441";
+      tag = "2012.10.28";
       hash = "sha256-490Y+f02VD4MhyV7fqqZmoLXXL+m3OTf6kA/p1HIYg8=";
     };
     meta.homepage = "https://github.com/vim-scripts/Colour-Sampler-Pack/";
@@ -74,12 +74,12 @@ final: prev: {
 
   CopilotChat-nvim = buildVimPlugin {
     pname = "CopilotChat.nvim";
-    version = "4.7.4-unstable-2026-04-15";
+    version = "4.7.4-unstable-2026-04-16";
     src = fetchFromGitHub {
       owner = "CopilotC-Nvim";
       repo = "CopilotChat.nvim";
-      rev = "8b58670b69eb85f764b653081b42c9ed147583a1";
-      hash = "sha256-f7A5WJettMJbnwr7URoeQNMQ0ClXe44qT2wt85vkGHQ=";
+      rev = "5378035c2eb4089de245473dec1768e0986543bd";
+      hash = "sha256-dNDBRf/zZ7r4mNVNwST9PCm4QR9AQA/PPIbTXFT+C4k=";
     };
     meta.homepage = "https://github.com/CopilotC-Nvim/CopilotChat.nvim/";
     meta.hydraPlatforms = [ ];
@@ -87,12 +87,12 @@ final: prev: {
 
   Coqtail = buildVimPlugin {
     pname = "Coqtail";
-    version = "1.9.0-unstable-2026-04-04";
+    version = "1.9.0";
     src = fetchFromGitHub {
       owner = "whonore";
       repo = "Coqtail";
-      rev = "e509843fcd41e0bf507283a32fa1316b4fcf92e1";
-      hash = "sha256-xXhutkemEQ6Qwbpg4buVCTUdVBPejrAPpwmaoBmnswU=";
+      tag = "v1.9.0";
+      hash = "sha256-VKTfLdU7SwQohuTNefuhS5KCPbGLCDsr/mTABq+8hlk=";
     };
     meta.homepage = "https://github.com/whonore/Coqtail/";
     meta.hydraPlatforms = [ ];
@@ -100,11 +100,11 @@ final: prev: {
 
   DoxygenToolkit-vim = buildVimPlugin {
     pname = "DoxygenToolkit.vim";
-    version = "0.2.13-unstable-2010-11-06";
+    version = "0.2.13";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "DoxygenToolkit.vim";
-      rev = "afd8663d36d2ec19d26befdb10e89e912d26bbd3";
+      tag = "0.2.13";
       hash = "sha256-uaA48i+lhwvYP6PGH4lTBaJh0Lnkda+lxNASKUCkSP0=";
     };
     meta.homepage = "https://github.com/vim-scripts/DoxygenToolkit.vim/";
@@ -152,11 +152,11 @@ final: prev: {
 
   Improved-AnsiEsc = buildVimPlugin {
     pname = "Improved-AnsiEsc";
-    version = "13.2-unstable-2015-08-26";
+    version = "13.2@1";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "Improved-AnsiEsc";
-      rev = "e1c59a8e9203fab6b9150721f30548916da73351";
+      tag = "13.2@1";
       hash = "sha256-f2lJfi8yDb8W1NCQMMiaypZjTknkq3R/vr9O8SfRsuo=";
     };
     meta.homepage = "https://github.com/vim-scripts/Improved-AnsiEsc/";
@@ -165,7 +165,7 @@ final: prev: {
 
   Ionide-vim = buildVimPlugin {
     pname = "Ionide-vim";
-    version = "0-unstable-2026-04-10";
+    version = "43-unstable-2026-04-10";
     src = fetchFromGitHub {
       owner = "ionide";
       repo = "Ionide-vim";
@@ -204,11 +204,11 @@ final: prev: {
 
   LazyVim = buildVimPlugin {
     pname = "LazyVim";
-    version = "15.15.0-unstable-2026-04-02";
+    version = "15.15.0";
     src = fetchFromGitHub {
       owner = "LazyVim";
       repo = "LazyVim";
-      rev = "83d90f339defdb109a6ede333865a66ffc7ef6aa";
+      tag = "v15.15.0";
       hash = "sha256-IANdrxjLdthOPjKuYqkWBDkbqwX0CxOO0heCFNnQFCA=";
     };
     meta.homepage = "https://github.com/LazyVim/LazyVim/";
@@ -217,12 +217,12 @@ final: prev: {
 
   LeaderF = buildVimPlugin {
     pname = "LeaderF";
-    version = "2.00-unstable-2026-04-15";
+    version = "2.00";
     src = fetchFromGitHub {
       owner = "Yggdroot";
       repo = "LeaderF";
-      rev = "9a0eeaf016798b253420a8264668d7a7a2c627e3";
-      hash = "sha256-T0p58vd8jeACpe3QIn/XUoz2YRGsEDaLd/k+/ihO9ds=";
+      tag = "v2.00";
+      hash = "sha256-o8f1BrmYgMcYgoTAIZpH/YRnHE7hmWxpS8gRD/dB5rE=";
     };
     meta.homepage = "https://github.com/Yggdroot/LeaderF/";
     meta.hydraPlatforms = [ ];
@@ -334,11 +334,11 @@ final: prev: {
 
   PreserveNoEOL = buildVimPlugin {
     pname = "PreserveNoEOL";
-    version = "1.01-unstable-2013-06-14";
+    version = "1.01";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "PreserveNoEOL";
-      rev = "940e3ce90e54d8680bec1135a21dcfbd6c9bfb62";
+      tag = "1.01";
       hash = "sha256-7WGs7nPJoRCN/vaeg9SgtJK+ZhQI3AvAytK4L/KVRpw=";
     };
     meta.homepage = "https://github.com/vim-scripts/PreserveNoEOL/";
@@ -386,11 +386,11 @@ final: prev: {
 
   Rename = buildVimPlugin {
     pname = "Rename";
-    version = "0.3-unstable-2011-08-31";
+    version = "0.3";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "Rename";
-      rev = "b240f28d2ede65fa77cd99fe045efe79202f7a34";
+      tag = "0.3";
       hash = "sha256-2RD+9Wsfwo49yZhLoMhqtj/2VotJrcDYD0gw/8nzNbQ=";
     };
     meta.homepage = "https://github.com/vim-scripts/Rename/";
@@ -399,11 +399,11 @@ final: prev: {
 
   ReplaceWithRegister = buildVimPlugin {
     pname = "ReplaceWithRegister";
-    version = "1.42-unstable-2014-10-31";
+    version = "1.42";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "ReplaceWithRegister";
-      rev = "832efc23111d19591d495dc72286de2fb0b09345";
+      tag = "1.42";
       hash = "sha256-D2FoV9G5u4MrOJhZmCdZtE+C5ya5pP/DSmUGWVDXYFU=";
     };
     meta.homepage = "https://github.com/vim-scripts/ReplaceWithRegister/";
@@ -412,12 +412,12 @@ final: prev: {
 
   SchemaStore-nvim = buildVimPlugin {
     pname = "SchemaStore.nvim";
-    version = "0-unstable-2026-04-12";
+    version = "0-unstable-2026-04-17";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "SchemaStore.nvim";
-      rev = "b2e84d00db4d5432f471d58898e796b478f075a7";
-      hash = "sha256-C0p2Rh+Eqy6UdKgo9zP8g5hSsCtc+gRWZejl7LK7dBs=";
+      rev = "250aed7415ddd6cb3ea321490c7b35094ed9148d";
+      hash = "sha256-UQ+6s4tMJ8z+UJ41ZX1HJTiDsbkYFEUSDb+N8jVBAeY=";
     };
     meta.homepage = "https://github.com/b0o/SchemaStore.nvim/";
     meta.hydraPlatforms = [ ];
@@ -438,11 +438,11 @@ final: prev: {
 
   ShowMultiBase = buildVimPlugin {
     pname = "ShowMultiBase";
-    version = "1.0-unstable-2010-10-18";
+    version = "1.0";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "ShowMultiBase";
-      rev = "85a39fd12668ce973d3d9282263912b2b8f0d338";
+      tag = "1.0";
       hash = "sha256-EX39LVrFST7KgiM91Udq1BEBokK7KIj5FPB9qEQZ5UE=";
     };
     meta.homepage = "https://github.com/vim-scripts/ShowMultiBase/";
@@ -464,11 +464,11 @@ final: prev: {
 
   SmartCase = buildVimPlugin {
     pname = "SmartCase";
-    version = "1.0.2-unstable-2010-10-18";
+    version = "1.0.2";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "SmartCase";
-      rev = "e8a737fae8961e45f270f255d43d16c36ac18f27";
+      tag = "1.0.2";
       hash = "sha256-fPAt51rG7DI2vwtRZr8rWAlDswp6O9m4+ob5N5QpDho=";
     };
     meta.homepage = "https://github.com/vim-scripts/SmartCase/";
@@ -503,11 +503,11 @@ final: prev: {
 
   VimCompletesMe = buildVimPlugin {
     pname = "VimCompletesMe";
-    version = "1.2.1-unstable-2015-04-20";
+    version = "1.2.1";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "VimCompletesMe";
-      rev = "b915ac2c081dd5aec69b561b04a8ac1778d2277c";
+      tag = "1.2.1";
       hash = "sha256-k2bp13fZvXLy4Lcm6BnfWu10eQuATU0WVPV/6lQOVFU=";
     };
     meta.homepage = "https://github.com/vim-scripts/VimCompletesMe/";
@@ -568,11 +568,11 @@ final: prev: {
 
   YankRing-vim = buildVimPlugin {
     pname = "YankRing.vim";
-    version = "19.0-unstable-2015-07-29";
+    version = "19.0";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "YankRing.vim";
-      rev = "28854abef8fa4ebd3cb219aefcf22566997d8f65";
+      tag = "19.0";
       hash = "sha256-vEMx9TgjDx8AmjHVOHurW1/zYobyRsQdNTA/rNtFt30=";
     };
     meta.homepage = "https://github.com/vim-scripts/YankRing.vim/";
@@ -595,11 +595,11 @@ final: prev: {
 
   a-vim = buildVimPlugin {
     pname = "a.vim";
-    version = "2.18-unstable-2010-11-06";
+    version = "2.18";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "a.vim";
-      rev = "2cbe946206ec622d9d8cf2c99317f204c4d41885";
+      tag = "2.18";
       hash = "sha256-ygmChz7YHn9lRaZiO3NRBMV0/lgNXyGwqj3BVX7awkA=";
     };
     meta.homepage = "https://github.com/vim-scripts/a.vim/";
@@ -699,11 +699,11 @@ final: prev: {
 
   aerial-nvim = buildVimPlugin {
     pname = "aerial.nvim";
-    version = "3.1.0-unstable-2026-02-25";
+    version = "3.1.0";
     src = fetchFromGitHub {
       owner = "stevearc";
       repo = "aerial.nvim";
-      rev = "645d108a5242ec7b378cbe643eb6d04d4223f034";
+      tag = "v3.1.0";
       hash = "sha256-ugzNA/+Z2ReIy/8ks9wHEtmpTwpr8qqVR0xemw+GrUc=";
       fetchSubmodules = true;
     };
@@ -765,11 +765,11 @@ final: prev: {
 
   aider-nvim = buildVimPlugin {
     pname = "aider.nvim";
-    version = "0.7.0-unstable-2025-04-17";
+    version = "0.7.0";
     src = fetchFromGitHub {
       owner = "joshuavial";
       repo = "aider.nvim";
-      rev = "1e5fc680a764d2b93f342005d7e4415fec469088";
+      tag = "v0.7.0";
       hash = "sha256-JJP1om3cJQC1/0wh2GFQCnMhPBgCKsiLZxc+xiuxjzg=";
     };
     meta.homepage = "https://github.com/joshuavial/aider.nvim/";
@@ -817,11 +817,11 @@ final: prev: {
 
   align = buildVimPlugin {
     pname = "align";
-    version = "37-43-unstable-2012-08-08";
+    version = "37-43";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "align";
-      rev = "787662fe90cd057942bc5b682fd70c87e1a9dd77";
+      tag = "37-43";
       hash = "sha256-97V2Q1c3DwNUZVa9RVWIN/N5Cw6Gr622PNBNcUpmiik=";
     };
     meta.homepage = "https://github.com/vim-scripts/align/";
@@ -843,12 +843,12 @@ final: prev: {
 
   alpha-nvim = buildVimPlugin {
     pname = "alpha-nvim";
-    version = "0-unstable-2026-04-14";
+    version = "0-unstable-2026-04-17";
     src = fetchFromGitHub {
       owner = "goolord";
       repo = "alpha-nvim";
-      rev = "7563da4a861ee6b3ed674d0ee5c5c0bd19383a38";
-      hash = "sha256-LfGIDjFN8jECnKrnOQQPyOsWMPQaFidfkgjYS93srpA=";
+      rev = "6c6a89d5b068b5251c8bdf0dd57bb921bcfeeb09";
+      hash = "sha256-g0uhWP8OREJifcjLjNAK43lNmtWXVIEUwTORfLuX1RQ=";
     };
     meta.homepage = "https://github.com/goolord/alpha-nvim/";
     meta.hydraPlatforms = [ ];
@@ -895,12 +895,12 @@ final: prev: {
 
   ansible-vim = buildVimPlugin {
     pname = "ansible-vim";
-    version = "4.0-unstable-2026-04-06";
+    version = "5.0";
     src = fetchFromGitHub {
       owner = "pearofducks";
       repo = "ansible-vim";
-      rev = "024274576de77db723eb1f0478da046fc5f1507f";
-      hash = "sha256-rMHGsS31CYhCM2Ks+OAWBodFvKEsfQYGybtx98fri84=";
+      tag = "5.0";
+      hash = "sha256-dGlvaxZw2woaau78en3QH//a7JhI+GHTMIzW8uNjtmc=";
     };
     meta.homepage = "https://github.com/pearofducks/ansible-vim/";
     meta.hydraPlatforms = [ ];
@@ -934,11 +934,11 @@ final: prev: {
 
   argtextobj-vim = buildVimPlugin {
     pname = "argtextobj.vim";
-    version = "1.1.1-unstable-2010-10-18";
+    version = "1.1.1";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "argtextobj.vim";
-      rev = "f3fbe427f7b4ec436416a5816d714dc917dc530b";
+      tag = "1.1.1";
       hash = "sha256-iFga589ovZztvCZ7/zeTshmVyLRXGvGLxMHP2mCBktA=";
     };
     meta.homepage = "https://github.com/vim-scripts/argtextobj.vim/";
@@ -960,11 +960,11 @@ final: prev: {
 
   arshlib-nvim = buildVimPlugin {
     pname = "arshlib.nvim";
-    version = "2.0.1-unstable-2024-05-18";
+    version = "2.0.1";
     src = fetchFromGitHub {
       owner = "arsham";
       repo = "arshlib.nvim";
-      rev = "111fd439268adda206a24b133096893869a50764";
+      tag = "v2.0.1";
       hash = "sha256-NuRh9VPztFdPdqUX8yuUes084pXkSZStWp6ewUlgqso=";
     };
     meta.homepage = "https://github.com/arsham/arshlib.nvim/";
@@ -973,12 +973,12 @@ final: prev: {
 
   artio-nvim = buildVimPlugin {
     pname = "artio.nvim";
-    version = "0-unstable-2026-04-07";
+    version = "0-unstable-2026-04-18";
     src = fetchFromGitHub {
       owner = "comfysage";
       repo = "artio.nvim";
-      rev = "207c1ece931eaf40e310ecb3436312c586c26756";
-      hash = "sha256-OGL/ECEgzjUYHaN65HtlnkGzTxbFd9hf5sBr7YMp2Ks=";
+      rev = "8aedc0cd8f8efd8e6062fc478f0be2b9eb31d40d";
+      hash = "sha256-S94KIu2ATE9tprJw83GQj7icrMixPsZ33WjmHm5kf4g=";
     };
     meta.homepage = "https://github.com/comfysage/artio.nvim/";
     meta.hydraPlatforms = [ ];
@@ -986,12 +986,12 @@ final: prev: {
 
   astrocore = buildVimPlugin {
     pname = "astrocore";
-    version = "3.0.1-unstable-2026-04-13";
+    version = "3.0.2";
     src = fetchFromGitHub {
       owner = "AstroNvim";
       repo = "astrocore";
-      rev = "a9e8285d30984dfd4edb96c7e772d463c84eba30";
-      hash = "sha256-UnFsMf4zfr8kQrL756lAXXmFubCZtY5GLeMW9+If2/o=";
+      tag = "v3.0.2";
+      hash = "sha256-4yf49at22utcEVrLftI8X0iBrcbfVqlZpreXkM0q63E=";
     };
     meta.homepage = "https://github.com/AstroNvim/astrocore/";
     meta.hydraPlatforms = [ ];
@@ -999,11 +999,11 @@ final: prev: {
 
   astrolsp = buildVimPlugin {
     pname = "astrolsp";
-    version = "4.0.0-unstable-2026-03-30";
+    version = "4.0.0";
     src = fetchFromGitHub {
       owner = "AstroNvim";
       repo = "astrolsp";
-      rev = "ebc1676127b3bfbd46e3e26589b104853cac3730";
+      tag = "v4.0.0";
       hash = "sha256-N8uwx9PpGey0itrvq/OKOEwtRxXfto0MQ5Tbb7Bnc8w=";
     };
     meta.homepage = "https://github.com/AstroNvim/astrolsp/";
@@ -1012,12 +1012,12 @@ final: prev: {
 
   astrotheme = buildVimPlugin {
     pname = "astrotheme";
-    version = "4.10.1-unstable-2026-02-20";
+    version = "4.10.1";
     src = fetchFromGitHub {
       owner = "AstroNvim";
       repo = "astrotheme";
-      rev = "4ed9d1110e62b8965cd35ba9419237057bb41550";
-      hash = "sha256-MdcAj3cyfdnf2uo7AkdZlouNlfCPPQX6B92W1tQOlfE=";
+      tag = "v4.10.1";
+      hash = "sha256-rh/cbZcGhpdaprhEs9Cgi2YYNT3B+L+djwFpCn44qeI=";
     };
     meta.homepage = "https://github.com/AstroNvim/astrotheme/";
     meta.hydraPlatforms = [ ];
@@ -1025,11 +1025,11 @@ final: prev: {
 
   astroui = buildVimPlugin {
     pname = "astroui";
-    version = "4.0.0-unstable-2026-03-30";
+    version = "4.0.0";
     src = fetchFromGitHub {
       owner = "AstroNvim";
       repo = "astroui";
-      rev = "920dd5df6629a9076a11ea10f0d21f4225203585";
+      tag = "v4.0.0";
       hash = "sha256-290PxuIz8Pc1UWz6Huy0ZQH1CxGeoqN5x2U+VDCRBJc=";
     };
     meta.homepage = "https://github.com/AstroNvim/astroui/";
@@ -1194,12 +1194,12 @@ final: prev: {
 
   aurora = buildVimPlugin {
     pname = "aurora";
-    version = "0.11-unstable-2026-04-09";
+    version = "0.11";
     src = fetchFromGitHub {
       owner = "ray-x";
       repo = "aurora";
-      rev = "a7b2199d4463e4998dae4f4fcd6f811f4acd7769";
-      hash = "sha256-bnWvQ3IKh7xNUbsvLxHk/q7sLwDW0wwUh4YsZVZa5QA=";
+      tag = "v0.11";
+      hash = "sha256-GSelduKp3s2M6litBAbxGBCoGnD4elNyAAXyrOQwCLw=";
     };
     meta.homepage = "https://github.com/ray-x/aurora/";
     meta.hydraPlatforms = [ ];
@@ -1207,12 +1207,12 @@ final: prev: {
 
   auto-fix-return-nvim = buildVimPlugin {
     pname = "auto-fix-return.nvim";
-    version = "0.4.0-unstable-2026-02-21";
+    version = "0.4.0";
     src = fetchFromGitHub {
       owner = "Jay-Madden";
       repo = "auto-fix-return.nvim";
-      rev = "986e866d4c341b3d95f7794e96f2a6da4319b047";
-      hash = "sha256-Ebb1vsNQuofWfxD+zOj1piOITSjXW4DTV0nM+P3cZyA=";
+      tag = "v0.4.0";
+      hash = "sha256-dM9ZWncbVjRNk0VsGhngtPBM0kvSegnh1uXmljwCx8s=";
     };
     meta.homepage = "https://github.com/Jay-Madden/auto-fix-return.nvim/";
     meta.hydraPlatforms = [ ];
@@ -1246,12 +1246,12 @@ final: prev: {
 
   auto-pairs = buildVimPlugin {
     pname = "auto-pairs";
-    version = "2.0.0-unstable-2019-02-27";
+    version = "2.0.0";
     src = fetchFromGitHub {
       owner = "jiangmiao";
       repo = "auto-pairs";
-      rev = "39f06b873a8449af8ff6a3eee716d3da14d63a76";
-      hash = "sha256-zyLwbGp0y5XuLCbA7A3NL9EHh5jf9K7X7XerykoJrsM=";
+      tag = "v2.0.0";
+      hash = "sha256-ASK4CWWIhD1C6dwHFpMrUUXlwGrUyJrZmCIyy3LVuV8=";
     };
     meta.homepage = "https://github.com/jiangmiao/auto-pairs/";
     meta.hydraPlatforms = [ ];
@@ -1259,11 +1259,11 @@ final: prev: {
 
   auto-save-nvim = buildVimPlugin {
     pname = "auto-save.nvim";
-    version = "1.1.0-unstable-2026-03-30";
+    version = "1.2.0";
     src = fetchFromGitHub {
       owner = "okuuva";
       repo = "auto-save.nvim";
-      rev = "9aabcb8396224dcbf8d51c0c1d620d88a46e89d7";
+      tag = "v1.2.0";
       hash = "sha256-udN8ETRYKmVEeu+/2J6yZHnnBWtnLV7yKiOY0AvS8rg=";
     };
     meta.homepage = "https://github.com/okuuva/auto-save.nvim/";
@@ -1272,7 +1272,7 @@ final: prev: {
 
   auto-session = buildVimPlugin {
     pname = "auto-session";
-    version = "0-unstable-2026-02-15";
+    version = "2.5.1-unstable-2026-02-15";
     src = fetchFromGitHub {
       owner = "rmagatti";
       repo = "auto-session";
@@ -1298,12 +1298,12 @@ final: prev: {
 
   autolist-nvim = buildVimPlugin {
     pname = "autolist.nvim";
-    version = "3.0.2-unstable-2026-04-04";
+    version = "3.0.2";
     src = fetchFromGitHub {
       owner = "gaoDean";
       repo = "autolist.nvim";
-      rev = "339499695d3be8c44aefef1d2516464758957004";
-      hash = "sha256-zjc1RnL26LEPSBw2WNnKK+lOGqvKAuuIfAciIP8dD1U=";
+      tag = "v3.0.2";
+      hash = "sha256-UhiTOxHDt/NpslKbnuUswrK9aQKhm+eynI94tVU9JqA=";
     };
     meta.homepage = "https://github.com/gaoDean/autolist.nvim/";
     meta.hydraPlatforms = [ ];
@@ -1311,11 +1311,11 @@ final: prev: {
 
   autoload_cscope-vim = buildVimPlugin {
     pname = "autoload_cscope.vim";
-    version = "0.5-unstable-2011-01-28";
+    version = "0.5";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "autoload_cscope.vim";
-      rev = "26f428f400d96d25a9d633e6314f6e1760923db1";
+      tag = "0.5";
       hash = "sha256-x8JHwQI/Z5S0IhA1EHFteGDOLTK0f8CCULqGZsk0EJQ=";
     };
     meta.homepage = "https://github.com/vim-scripts/autoload_cscope.vim/";
@@ -1467,12 +1467,12 @@ final: prev: {
 
   base16-nvim = buildVimPlugin {
     pname = "base16-nvim";
-    version = "0-unstable-2026-04-14";
+    version = "0-unstable-2026-04-19";
     src = fetchFromGitHub {
       owner = "RRethy";
       repo = "base16-nvim";
-      rev = "4a6ef31745f851e11424a12b63fb3d2a80b2916c";
-      hash = "sha256-3foS2WjStIymiS03aUgYrgNl1eB+zg8FZHspOEwPOMk=";
+      rev = "17781884af64e4205f84dde41d6030a61d0eb0dc";
+      hash = "sha256-j/QwImtvOHSLaoYR5nUOncmTFHrhdDPt30y3K8L2UFc=";
     };
     meta.homepage = "https://github.com/RRethy/base16-nvim/";
     meta.hydraPlatforms = [ ];
@@ -1519,11 +1519,11 @@ final: prev: {
 
   bats-vim = buildVimPlugin {
     pname = "bats.vim";
-    version = "0.1.0-unstable-2013-07-03";
+    version = "0.1.0";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "bats.vim";
-      rev = "3c283f594ff8bc7fb0c25cd07ebef0f17385f94a";
+      tag = "0.1.0";
       hash = "sha256-fceXwNwSB2pzVQDMVU1mx1aMRpow22hY5fcVf1yDwxk=";
     };
     meta.homepage = "https://github.com/vim-scripts/bats.vim/";
@@ -1584,11 +1584,11 @@ final: prev: {
 
   bitbake = buildVimPlugin {
     pname = "bitbake";
-    version = "2.12.0-unstable-2026-04-08";
+    version = "6.0_M3";
     src = fetchFromGitHub {
       owner = "openembedded";
       repo = "bitbake";
-      rev = "5d722b5d65e4eef7befe6376983385421e993f86";
+      tag = "yocto-6.0_M3";
       hash = "sha256-nOnNIXRUxsYNaEBhWuzCMTg37C9/S4ekxNbCpvBe+TU=";
     };
     meta.homepage = "https://github.com/openembedded/bitbake/";
@@ -1662,12 +1662,12 @@ final: prev: {
 
   blink-cmp-dictionary = buildVimPlugin {
     pname = "blink-cmp-dictionary";
-    version = "3.0.1-unstable-2026-02-26";
+    version = "3.0.1";
     src = fetchFromGitHub {
       owner = "Kaiser-Yang";
       repo = "blink-cmp-dictionary";
-      rev = "35142bba869b869715e91a99d2f46bcf93fca4ae";
-      hash = "sha256-idDHERqdqKB8/we00oVEo1sTDqrwPRTsuWmmG0ISeoE=";
+      tag = "v3.0.1";
+      hash = "sha256-z41OnVbJAQe4FMvdazs0Uw8sAOyXEBJcx3IVqjOWGyI=";
     };
     meta.homepage = "https://github.com/Kaiser-Yang/blink-cmp-dictionary/";
     meta.hydraPlatforms = [ ];
@@ -1727,12 +1727,12 @@ final: prev: {
 
   blink-cmp-npm-nvim = buildVimPlugin {
     pname = "blink-cmp-npm.nvim";
-    version = "0.3.0-unstable-2025-05-18";
+    version = "0.3.0";
     src = fetchFromGitHub {
       owner = "alexandre-abrioux";
       repo = "blink-cmp-npm.nvim";
-      rev = "f316507437aa893dbb7aa6709ac9cd68375b3670";
-      hash = "sha256-cj1MTP+TmIHMllJEv4XJj4wHjc8nCfMNbEg8YUEqvsQ=";
+      tag = "v0.3.0";
+      hash = "sha256-0j8CljfXsEoZ+FkxB/YrT2YHvg87j1eyuhGgjxh+Dg0=";
     };
     meta.homepage = "https://github.com/alexandre-abrioux/blink-cmp-npm.nvim/";
     meta.hydraPlatforms = [ ];
@@ -1766,11 +1766,11 @@ final: prev: {
 
   blink-cmp-words = buildVimPlugin {
     pname = "blink-cmp-words";
-    version = "1.0.0-unstable-2025-08-06";
+    version = "1.0.0";
     src = fetchFromGitHub {
       owner = "archie-judd";
       repo = "blink-cmp-words";
-      rev = "d6a56f532a1826b4f3aeed4d5e2fe7b8743a9244";
+      tag = "v1.0.0";
       hash = "sha256-x4VSBDdcij4BkvIzkFnGVtJvq+ow1rTtZk9MWeTlzpE=";
     };
     meta.homepage = "https://github.com/archie-judd/blink-cmp-words/";
@@ -1831,11 +1831,11 @@ final: prev: {
 
   blink-indent = buildVimPlugin {
     pname = "blink.indent";
-    version = "2.1.2-unstable-2026-01-13";
+    version = "2.1.2";
     src = fetchFromGitHub {
       owner = "Saghen";
       repo = "blink.indent";
-      rev = "9c80820ca77218a8d28e70075d6f44a1609911fe";
+      tag = "v2.1.2";
       hash = "sha256-SS66JZFCX8viYxYaObASlwtrG5h7yHbVvRBVXBNXkng=";
     };
     meta.homepage = "https://github.com/Saghen/blink.indent/";
@@ -1857,12 +1857,12 @@ final: prev: {
 
   blink-ripgrep-nvim = buildVimPlugin {
     pname = "blink-ripgrep.nvim";
-    version = "2.2.5-unstable-2026-04-13";
+    version = "2.2.5";
     src = fetchFromGitHub {
       owner = "mikavilpas";
       repo = "blink-ripgrep.nvim";
-      rev = "13b3e890755a1d1e4947d984b129e9defe787366";
-      hash = "sha256-+tsUWXKnHkaHyEaB1UHWr3B3LuNdz+iMwha0h0gD58A=";
+      tag = "v2.2.5";
+      hash = "sha256-ZTgRsY4efkihWAdJ6XiIdXipYLDq6DJiA303zXybzw0=";
     };
     meta.homepage = "https://github.com/mikavilpas/blink-ripgrep.nvim/";
     meta.hydraPlatforms = [ ];
@@ -1870,11 +1870,11 @@ final: prev: {
 
   bloat-nvim = buildVimPlugin {
     pname = "bloat.nvim";
-    version = "2025.04.30-unstable-2025-04-30";
+    version = "2025.04.30";
     src = fetchFromGitHub {
       owner = "dundalek";
       repo = "bloat.nvim";
-      rev = "f90bef655ac40fecbaae53e10db1cf7894d090b1";
+      tag = "2025.04.30";
       hash = "sha256-MYMLRpF0xFNr4SqJGekxKA+fbhOUlv7LYZOLEwhiBSo=";
     };
     meta.homepage = "https://github.com/dundalek/bloat.nvim/";
@@ -1974,11 +1974,11 @@ final: prev: {
 
   bufexplorer = buildVimPlugin {
     pname = "bufexplorer";
-    version = "7.14.0-unstable-2026-03-17";
+    version = "7.14.0";
     src = fetchFromGitHub {
       owner = "jlanzarotta";
       repo = "bufexplorer";
-      rev = "77d7aa8dd388a777a547410023927c78762c5060";
+      tag = "7.14.0";
       hash = "sha256-IRmhtjd6oXNwETCF98jIyoZJRbEeXZ8dcw6vH5ywugo=";
     };
     meta.homepage = "https://github.com/jlanzarotta/bufexplorer/";
@@ -2000,11 +2000,11 @@ final: prev: {
 
   bufferline-nvim = buildVimPlugin {
     pname = "bufferline.nvim";
-    version = "4.9.1-unstable-2025-01-14";
+    version = "4.9.1";
     src = fetchFromGitHub {
       owner = "akinsho";
       repo = "bufferline.nvim";
-      rev = "655133c3b4c3e5e05ec549b9f8cc2894ac6f51b3";
+      tag = "v4.9.1";
       hash = "sha256-ae4MB6+6v3awvfSUWlau9ASJ147ZpwuX1fvJdfMwo1Q=";
     };
     meta.homepage = "https://github.com/akinsho/bufferline.nvim/";
@@ -2078,12 +2078,12 @@ final: prev: {
 
   catppuccin-nvim = buildVimPlugin {
     pname = "catppuccin-nvim";
-    version = "2.0.0-unstable-2026-04-06";
+    version = "2.0.0";
     src = fetchFromGitHub {
       owner = "catppuccin";
       repo = "nvim";
-      rev = "426dbebe06b5c69fd846ceb17b42e12f890aedf1";
-      hash = "sha256-qs74a/h9nUoI1uZ7Rlh8krgWkTaIh4SaHshhPiDwBis=";
+      tag = "v2.0.0";
+      hash = "sha256-7R4jo4tLHuS34hikP+TeI3TH16qF7CAhhmChhzJ8NtQ=";
     };
     meta.homepage = "https://github.com/catppuccin/nvim/";
     meta.hydraPlatforms = [ ];
@@ -2156,12 +2156,12 @@ final: prev: {
 
   changeColorScheme-vim = buildVimPlugin {
     pname = "changeColorScheme.vim";
-    version = "0.12-unstable-2010-10-18";
+    version = "0.12";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "changeColorScheme.vim";
-      rev = "b041d49f828629d72f2232531a230d1ec5de2405";
-      hash = "sha256-CUzMEy3DmRow/rMbvdd3dVKUlX6ENRdJE0WkmZ6Gy18=";
+      tag = "0.12";
+      hash = "sha256-8gC+QJRZPktc/o7hBeCFjd4VbAMTPzAnIOl1MXc56Yw=";
     };
     meta.homepage = "https://github.com/vim-scripts/changeColorScheme.vim/";
     meta.hydraPlatforms = [ ];
@@ -2182,11 +2182,11 @@ final: prev: {
 
   checkmate-nvim = buildVimPlugin {
     pname = "checkmate.nvim";
-    version = "0.12.0-unstable-2025-11-15";
+    version = "0.12.0";
     src = fetchFromGitHub {
       owner = "bngarren";
       repo = "checkmate.nvim";
-      rev = "fc8edd6ecf8e4095ef878780e4bed83cc5c56c14";
+      tag = "v0.12.0";
       hash = "sha256-stV0WtkTj+7S1aPAbu1unP755xO275Q1D7k/pl+NbHM=";
     };
     meta.homepage = "https://github.com/bngarren/checkmate.nvim/";
@@ -2208,12 +2208,12 @@ final: prev: {
 
   cinnamon-nvim = buildVimPlugin {
     pname = "cinnamon.nvim";
-    version = "1.2.5-unstable-2024-08-07";
+    version = "1.2.5";
     src = fetchFromGitHub {
       owner = "declancm";
       repo = "cinnamon.nvim";
-      rev = "450cb3247765fed7871b41ef4ce5fa492d834215";
-      hash = "sha256-kccQ4iFMSQ8kvE7hYz90hBrsDLo7VohFj/6lEZZiAO8=";
+      tag = "v1.2.5";
+      hash = "sha256-+nDYk3zkLlj9YkzfK8mbD22iLWaHpzHImxPt3EVfyV0=";
     };
     meta.homepage = "https://github.com/declancm/cinnamon.nvim/";
     meta.hydraPlatforms = [ ];
@@ -2221,12 +2221,12 @@ final: prev: {
 
   circles-nvim = buildVimPlugin {
     pname = "circles.nvim";
-    version = "2.0.1-unstable-2023-04-08";
+    version = "2.0.1";
     src = fetchFromGitHub {
       owner = "projekt0n";
       repo = "circles.nvim";
-      rev = "01b9ac1dc6c181f6982eddd57deb1fc7f92d7a70";
-      hash = "sha256-Ylpwvvac867QyusKlPu0pIhTSEVDzTyRNCnHY5xHXF0=";
+      tag = "v2.0.1";
+      hash = "sha256-vavBQv8UlgwCmVWAibgHQKG3bJ1zlzVMexdHWRMDbe8=";
     };
     meta.homepage = "https://github.com/projekt0n/circles.nvim/";
     meta.hydraPlatforms = [ ];
@@ -2234,12 +2234,12 @@ final: prev: {
 
   citruszest-nvim = buildVimPlugin {
     pname = "citruszest.nvim";
-    version = "0-unstable-2025-06-16";
+    version = "0-unstable-2026-04-16";
     src = fetchFromGitHub {
       owner = "zootedb0t";
       repo = "citruszest.nvim";
-      rev = "ce6749e4c3a842679cc302ce1c2db76c2d07f700";
-      hash = "sha256-cq2tCzG3RB6tRToZSI76fIHJG8oO95uoGVE+c4b5a9U=";
+      rev = "e6fed9ec3d0ac190b1387379c138ba5e23a1f4f9";
+      hash = "sha256-3MEAVKAblGysBhlrCf8j7Pf79tmylkjTnQkg6cvKMjg=";
     };
     meta.homepage = "https://github.com/zootedb0t/citruszest.nvim/";
     meta.hydraPlatforms = [ ];
@@ -2324,7 +2324,7 @@ final: prev: {
 
   clever-f-vim = buildVimPlugin {
     pname = "clever-f.vim";
-    version = "0-unstable-2022-10-15";
+    version = "1.7-unstable-2022-10-15";
     src = fetchFromGitHub {
       owner = "rhysd";
       repo = "clever-f.vim";
@@ -2415,11 +2415,11 @@ final: prev: {
 
   cmdalias-vim = buildVimPlugin {
     pname = "cmdalias.vim";
-    version = "3.0-unstable-2010-10-18";
+    version = "3.0";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "cmdalias.vim";
-      rev = "fd3aea59d57f5fed1b835a0e545540c9781c4bb3";
+      tag = "3.0";
       hash = "sha256-TMo/b2ESYQ0TxcufmpXjRfwFLPGxi0oAaYHV9lddZPg=";
     };
     meta.homepage = "https://github.com/vim-scripts/cmdalias.vim/";
@@ -2869,11 +2869,11 @@ final: prev: {
 
   cmp-pandoc-nvim = buildVimPlugin {
     pname = "cmp-pandoc.nvim";
-    version = "1.1.0-unstable-2023-03-03";
+    version = "1.1.0";
     src = fetchFromGitHub {
       owner = "aspeddro";
       repo = "cmp-pandoc.nvim";
-      rev = "30faa4456a7643c4cb02d8fa18438fd484ed7602";
+      tag = "v1.1.0";
       hash = "sha256-zkTOczQZQ59QiqiSxya9j8tOw+gtuFd7EK4gz+AAiTo=";
     };
     meta.homepage = "https://github.com/aspeddro/cmp-pandoc.nvim/";
@@ -2908,11 +2908,11 @@ final: prev: {
 
   cmp-rg = buildVimPlugin {
     pname = "cmp-rg";
-    version = "1.3.11-unstable-2024-11-12";
+    version = "1.3.11";
     src = fetchFromGitHub {
       owner = "lukas-reineke";
       repo = "cmp-rg";
-      rev = "70a43543f61b6083ba9c3b7deb9ccee671410ac6";
+      tag = "v1.3.11";
       hash = "sha256-IWYyZoXYyddW9wqR50E16IXFQAsFAjf93O/NkVGb9H8=";
     };
     meta.homepage = "https://github.com/lukas-reineke/cmp-rg/";
@@ -2999,11 +2999,11 @@ final: prev: {
 
   cmp-under-comparator = buildVimPlugin {
     pname = "cmp-under-comparator";
-    version = "1.0.1-unstable-2021-11-11";
+    version = "1.0.1";
     src = fetchFromGitHub {
       owner = "lukas-reineke";
       repo = "cmp-under-comparator";
-      rev = "6857f10272c3cfe930cece2afa2406e1385bfef8";
+      tag = "v1.0.1";
       hash = "sha256-sPZX+dbGKOUfcjme4qG82impwYZgLbN5eRmblxPtbKI=";
     };
     meta.homepage = "https://github.com/lukas-reineke/cmp-under-comparator/";
@@ -3155,11 +3155,11 @@ final: prev: {
 
   coc-lua = buildVimPlugin {
     pname = "coc-lua";
-    version = "2.0.6-unstable-2023-12-08";
+    version = "2.0.6";
     src = fetchFromGitHub {
       owner = "josa42";
       repo = "coc-lua";
-      rev = "ceedce75a82b3a6d33f33df7c079b5f7bd7ed952";
+      tag = "v2.0.6";
       hash = "sha256-tfZKX/M/L0K84CIgq0g9Xnoy2meuaTd9BET7WzD3/Ms=";
     };
     meta.homepage = "https://github.com/josa42/coc-lua/";
@@ -3181,12 +3181,12 @@ final: prev: {
 
   coc-nvim = buildVimPlugin {
     pname = "coc.nvim";
-    version = "0.0.82-unstable-2026-04-14";
+    version = "0.0.82-unstable-2026-04-17";
     src = fetchFromGitHub {
       owner = "neoclide";
       repo = "coc.nvim";
-      rev = "74dbe8d8b5889cbef02c2df44759a60d63507826";
-      hash = "sha256-skKuvMdAYm4+RBhFWjuhtFvzFbVP/QsEeRUVedcz6vw=";
+      rev = "4760873cd36831c555309f884a955ab66717d8c0";
+      hash = "sha256-p/xVUvewcB6DhfHeV6tj+RH+ijeFOxA6/qARG0obcrA=";
     };
     meta.homepage = "https://github.com/neoclide/coc.nvim/";
     meta.hydraPlatforms = [ ];
@@ -3246,11 +3246,11 @@ final: prev: {
 
   codecompanion-lualine-nvim = buildVimPlugin {
     pname = "codecompanion-lualine.nvim";
-    version = "0.1.8-unstable-2026-01-20";
+    version = "0.1.8";
     src = fetchFromGitHub {
       owner = "franco-ruggeri";
       repo = "codecompanion-lualine.nvim";
-      rev = "3e06ae6c233628103686de37b7abb363e50868ee";
+      tag = "v0.1.8";
       hash = "sha256-lIHyiBU3P1hxPY0CGKH1xj6cXCSKJ/2Hmc18gZLIXEU=";
     };
     meta.homepage = "https://github.com/franco-ruggeri/codecompanion-lualine.nvim/";
@@ -3259,12 +3259,12 @@ final: prev: {
 
   codecompanion-nvim = buildVimPlugin {
     pname = "codecompanion.nvim";
-    version = "19.11.0-unstable-2026-04-15";
+    version = "19.11.0";
     src = fetchFromGitHub {
       owner = "olimorris";
       repo = "codecompanion.nvim";
-      rev = "1d01c5e8befb7f0cd283641289f8e798f8a0a01c";
-      hash = "sha256-ZuKm1uEMQ74GfKHwEmVBMllJs3pX+MzBQdxVbwdcXY4=";
+      tag = "v19.11.0";
+      hash = "sha256-z8zcGgq5CBq5OlUZ+GfcvCgVrrFdGUMpJYR0duMigXA=";
     };
     meta.homepage = "https://github.com/olimorris/codecompanion.nvim/";
     meta.hydraPlatforms = [ ];
@@ -3272,11 +3272,11 @@ final: prev: {
 
   codecompanion-spinner-nvim = buildVimPlugin {
     pname = "codecompanion-spinner.nvim";
-    version = "0.2.5-unstable-2026-01-20";
+    version = "0.2.5";
     src = fetchFromGitHub {
       owner = "franco-ruggeri";
       repo = "codecompanion-spinner.nvim";
-      rev = "7797a81141e5de62eecebf2af561698ed58900dc";
+      tag = "v0.2.5";
       hash = "sha256-QSkiyV70kFkArCnTXYRR+Dt4i5XSq072tYnOnHbKEBc=";
     };
     meta.homepage = "https://github.com/franco-ruggeri/codecompanion-spinner.nvim/";
@@ -3285,12 +3285,12 @@ final: prev: {
 
   codesettings-nvim = buildVimPlugin {
     pname = "codesettings.nvim";
-    version = "1.6.7-unstable-2026-04-15";
+    version = "1.6.7";
     src = fetchFromGitHub {
       owner = "mrjones2014";
       repo = "codesettings.nvim";
-      rev = "90be8fe8045441a0bcd5541cdb619125e61e1bba";
-      hash = "sha256-2pywFdmNGTHebrrs5aW795jmfHw2vQJsmYAKLAaGCHM=";
+      tag = "v1.6.7";
+      hash = "sha256-7Ujon82GbVqD5K+lattVCYHkkGofvVEjbeqyaUeR2rU=";
     };
     meta.homepage = "https://github.com/mrjones2014/codesettings.nvim/";
     meta.hydraPlatforms = [ ];
@@ -3415,12 +3415,12 @@ final: prev: {
 
   command-t = buildVimPlugin {
     pname = "command-t";
-    version = "8.1-unstable-2026-04-09";
+    version = "8.1";
     src = fetchFromGitHub {
       owner = "wincent";
       repo = "command-t";
-      rev = "63aad032b04dc9d4ad590f0585105e835217f4ec";
-      hash = "sha256-bzmw5jFQXOpJ9e2wZ0opBg6UjGv9ygtgdR9EcmPW4po=";
+      tag = "8.1";
+      hash = "sha256-yp3kqhHQMtUFFPfbqgnrmmclx6r39k3ohen4Ys3s3BU=";
     };
     meta.homepage = "https://github.com/wincent/command-t/";
     meta.hydraPlatforms = [ ];
@@ -3441,12 +3441,12 @@ final: prev: {
 
   comment-box-nvim = buildVimPlugin {
     pname = "comment-box.nvim";
-    version = "1.0.2-unstable-2024-02-03";
+    version = "1.0.2";
     src = fetchFromGitHub {
       owner = "LudoPinelli";
       repo = "comment-box.nvim";
-      rev = "06bb771690bc9df0763d14769b779062d8f12bc5";
-      hash = "sha256-fbuN2L8M6AZRvIiKy9ECLgf3Uya6g5znfDaCgVF3XKA=";
+      tag = "v1.0.2";
+      hash = "sha256-2P8Zyd5ucOvihZdjgSmr7YlV0yuCn+LyHkCj9gPx/CY=";
     };
     meta.homepage = "https://github.com/LudoPinelli/comment-box.nvim/";
     meta.hydraPlatforms = [ ];
@@ -3598,12 +3598,12 @@ final: prev: {
 
   conjure = buildVimPlugin {
     pname = "conjure";
-    version = "4.60.0-unstable-2026-04-10";
+    version = "4.60.0";
     src = fetchFromGitHub {
       owner = "Olical";
       repo = "conjure";
-      rev = "f66b3e7f45d325bd556cd785502761e583971920";
-      hash = "sha256-Z7c4VFmh/bRHGXOtHlXYaQ2Iyp4PcfWbkcV4LopVz24=";
+      tag = "v4.60.0";
+      hash = "sha256-wz+nHMR6gYXGDxSAZExd7CItONY2MERYzDapNpKFLmc=";
     };
     meta.homepage = "https://github.com/Olical/conjure/";
     meta.hydraPlatforms = [ ];
@@ -3689,11 +3689,11 @@ final: prev: {
 
   copilot-lua = buildVimPlugin {
     pname = "copilot.lua";
-    version = "2.0.2-unstable-2026-04-11";
+    version = "2.0.2";
     src = fetchFromGitHub {
       owner = "zbirenbaum";
       repo = "copilot.lua";
-      rev = "ad7e729e9a6348f7da482be0271d452dbc4c8e2c";
+      tag = "v2.0.2";
       hash = "sha256-9e5nJI+ugkolwdzQ4/KT6Gz1rpSbOSnLfdUWT9LDJg0=";
     };
     meta.homepage = "https://github.com/zbirenbaum/copilot.lua/";
@@ -3715,11 +3715,11 @@ final: prev: {
 
   copilot-vim = buildVimPlugin {
     pname = "copilot.vim";
-    version = "1.59.0-unstable-2026-01-09";
+    version = "1.59.0";
     src = fetchFromGitHub {
       owner = "github";
       repo = "copilot.vim";
-      rev = "a12fd5672110c8aa7e3c8419e28c96943ca179be";
+      tag = "v1.59.0";
       hash = "sha256-McrihGscbvt2lqHil3NxHUfgx/IAFDf7tdbBkv4vTK4=";
     };
     meta.homepage = "https://github.com/github/copilot.vim/";
@@ -3975,12 +3975,12 @@ final: prev: {
 
   cyberdream-nvim = buildVimPlugin {
     pname = "cyberdream.nvim";
-    version = "5.4.0-unstable-2026-04-11";
+    version = "5.4.0";
     src = fetchFromGitHub {
       owner = "scottmckendry";
       repo = "cyberdream.nvim";
-      rev = "39f69ebcd8de69c741bb7a65353aa37dd0680ad1";
-      hash = "sha256-2ADg5XUAswPx9LWXgxRngPqfsdqkpbcIjtQscvR6lsc=";
+      tag = "v5.4.0";
+      hash = "sha256-lz9TlZRhJIUnv/4qTT8SoimRiY/vGFlrOKT3xc3FtoQ=";
     };
     meta.homepage = "https://github.com/scottmckendry/cyberdream.nvim/";
     meta.hydraPlatforms = [ ];
@@ -4040,11 +4040,11 @@ final: prev: {
 
   darkearth-nvim = buildVimPlugin {
     pname = "darkearth-nvim";
-    version = "2.4.2-unstable-2026-04-12";
+    version = "2.4.2";
     src = fetchFromGitHub {
       owner = "ptdewey";
       repo = "darkearth-nvim";
-      rev = "668968e81ce125544a3e25f21419c08bec9a3cc4";
+      tag = "v2.4.2";
       hash = "sha256-j7pFWOD/pbhjSmSepaWhB94Sawp7uHmkRhZDlo+bzxo=";
     };
     meta.homepage = "https://github.com/ptdewey/darkearth-nvim/";
@@ -4092,12 +4092,12 @@ final: prev: {
 
   dashboard-nvim = buildVimPlugin {
     pname = "dashboard-nvim";
-    version = "0-unstable-2026-04-03";
+    version = "0-unstable-2026-04-17";
     src = fetchFromGitHub {
       owner = "nvimdev";
       repo = "dashboard-nvim";
-      rev = "62a10d9d55132b338dd742afc3c8a2683f3dd426";
-      hash = "sha256-gT+RSBQmmJb+Z34qG+ibRuzbKsgpiMzxUv76ItEQIEk=";
+      rev = "f787e3462c2ee2b6117b17c1aa4ddf66cb6f57fe";
+      hash = "sha256-fzk/ThE6F0ssfeXTuVyO6KiMQSZz7YLxXwB4lbDz3CA=";
     };
     meta.homepage = "https://github.com/nvimdev/dashboard-nvim/";
     meta.hydraPlatforms = [ ];
@@ -4209,12 +4209,12 @@ final: prev: {
 
   ddc-vim = buildVimPlugin {
     pname = "ddc.vim";
-    version = "10.3.0-unstable-2026-04-05";
+    version = "10.3.0";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "ddc.vim";
-      rev = "b1eff146f035a3fb40ad41c7d69c7e09f89ba6b3";
-      hash = "sha256-RqngBulmngqQDSAyRR4QOJ0L7d3/Af0sMG1JcmRDsqA=";
+      tag = "v10.3.0";
+      hash = "sha256-vetnDOYWEg+iuMOFL2GYzVfuYgV94Jl8DzBDZxhAFf0=";
     };
     meta.homepage = "https://github.com/Shougo/ddc.vim/";
     meta.hydraPlatforms = [ ];
@@ -4235,12 +4235,12 @@ final: prev: {
 
   debugprint-nvim = buildVimPlugin {
     pname = "debugprint.nvim";
-    version = "7.1.1-unstable-2026-04-06";
+    version = "7.1.1";
     src = fetchFromGitHub {
       owner = "andrewferrier";
       repo = "debugprint.nvim";
-      rev = "01ff4d03e623243dc9302cdddc14b08bc2fbb7be";
-      hash = "sha256-0WzqJp0jqnFXkIE1aR4/TOWlUnxBIL7fVVuUkOXoP44=";
+      tag = "v7.1.1";
+      hash = "sha256-IKIl4Hg/fCwBlm3kc9MC6M7uZYvbRkvRrtHRe5U5/9c=";
     };
     meta.homepage = "https://github.com/andrewferrier/debugprint.nvim/";
     meta.hydraPlatforms = [ ];
@@ -4365,11 +4365,11 @@ final: prev: {
 
   denops-vim = buildVimPlugin {
     pname = "denops.vim";
-    version = "8.0.2-unstable-2026-03-22";
+    version = "8.0.2";
     src = fetchFromGitHub {
       owner = "vim-denops";
       repo = "denops.vim";
-      rev = "1df7a022d6e9cb3f6a3db43235e0f174ccd79e03";
+      tag = "v8.0.2";
       hash = "sha256-lj8yjZrwE9GfNPDIpH4tCI4TTJHkYRlFFCTdqMqWtZg=";
     };
     meta.homepage = "https://github.com/vim-denops/denops.vim/";
@@ -4744,12 +4744,12 @@ final: prev: {
 
   diffs-nvim = buildVimPlugin {
     pname = "diffs.nvim";
-    version = "0.3.2-unstable-2026-04-06";
+    version = "0.3.2";
     src = fetchFromGitHub {
       owner = "barrettruth";
       repo = "diffs.nvim";
-      rev = "77a5c7518bab5e396a778b96e46795a7c879131b";
-      hash = "sha256-p6OTSFNMdR7WctyNR6ixU6351MB8ZUbs5Lv26vXi3hQ=";
+      tag = "v0.3.2";
+      hash = "sha256-DZpDaQ8nV+i2k969TTo19UnBSaK5jQwzP9c/bCsRFAQ=";
     };
     meta.homepage = "https://github.com/barrettruth/diffs.nvim/";
     meta.hydraPlatforms = [ ];
@@ -4874,12 +4874,12 @@ final: prev: {
 
   dressing-nvim = buildVimPlugin {
     pname = "dressing.nvim";
-    version = "3.1.1-unstable-2025-02-12";
+    version = "3.1.1";
     src = fetchFromGitHub {
       owner = "stevearc";
       repo = "dressing.nvim";
-      rev = "2d7c2db2507fa3c4956142ee607431ddb2828639";
-      hash = "sha256-dBz+/gZA6O6fJy/GSgM6ZHGAR3MTGt/W1olzzTYRlgM=";
+      tag = "v3.1.1";
+      hash = "sha256-N4hB5wDgoqXrXxSfzDCrqmdDtdVvq+PtOS7FBPH7qXE=";
     };
     meta.homepage = "https://github.com/stevearc/dressing.nvim/";
     meta.hydraPlatforms = [ ];
@@ -4926,12 +4926,12 @@ final: prev: {
 
   easy-dotnet-nvim = buildVimPlugin {
     pname = "easy-dotnet.nvim";
-    version = "0-unstable-2026-04-15";
+    version = "0-unstable-2026-04-18";
     src = fetchFromGitHub {
       owner = "GustavEikaas";
       repo = "easy-dotnet.nvim";
-      rev = "008427f3df32f99abaff8803c9e42facc151d501";
-      hash = "sha256-vN5hiyRHaFloUCfzOeuV+0x6KE9caCw9en3s+IsGUvc=";
+      rev = "06cc3c7ffd02ef6c62dffea46d4f6e53f1962ef2";
+      hash = "sha256-+f1RvmFUWPpvw6EqOKmS0NBCwRgMX3mzPdF/DFUnEWM=";
     };
     meta.homepage = "https://github.com/GustavEikaas/easy-dotnet.nvim/";
     meta.hydraPlatforms = [ ];
@@ -4952,7 +4952,7 @@ final: prev: {
 
   echodoc-vim = buildVimPlugin {
     pname = "echodoc.vim";
-    version = "0-unstable-2022-11-27";
+    version = "1.2-unstable-2022-11-27";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "echodoc.vim";
@@ -5057,12 +5057,12 @@ final: prev: {
 
   elixir-tools-nvim = buildVimPlugin {
     pname = "elixir-tools.nvim";
-    version = "0.18.0-unstable-2025-11-24";
+    version = "0.18.0";
     src = fetchFromGitHub {
       owner = "elixir-tools";
       repo = "elixir-tools.nvim";
-      rev = "26aba63a5850bec6a2eff97a1aed859f29003ea9";
-      hash = "sha256-kxCH+HuE9YwvPRLjw947/6RDMchK2Vfph6baizfmbtM=";
+      tag = "v0.18.0";
+      hash = "sha256-FBhSMEaa/CwBMnuyUr8Q+flRo64onAt9mGYUNtM0mZs=";
     };
     meta.homepage = "https://github.com/elixir-tools/elixir-tools.nvim/";
     meta.hydraPlatforms = [ ];
@@ -5123,11 +5123,11 @@ final: prev: {
 
   emodeline = buildVimPlugin {
     pname = "emodeline";
-    version = "0.1-unstable-2010-10-18";
+    version = "0.1";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "emodeline";
-      rev = "19550795743876c2256021530209d83592f5924a";
+      tag = "0.1";
       hash = "sha256-IOeeZW2TbFEMCNxYtZYCGH5eUuRn2CkNZuiZuX4+PnU=";
     };
     meta.homepage = "https://github.com/vim-scripts/emodeline/";
@@ -5149,11 +5149,11 @@ final: prev: {
 
   errormarker-vim = buildVimPlugin {
     pname = "errormarker.vim";
-    version = "0.2-unstable-2015-01-26";
+    version = "0.2";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "errormarker.vim";
-      rev = "eab7ae1d8961d3512703aa9eadefbde5f062a970";
+      tag = "0.2";
       hash = "sha256-qsPPp3H7o+GtRXha+OoVWkCq795TwnHcyxtkhwwJ0IU=";
     };
     meta.homepage = "https://github.com/vim-scripts/errormarker.vim/";
@@ -5175,12 +5175,12 @@ final: prev: {
 
   everforest = buildVimPlugin {
     pname = "everforest";
-    version = "0.3.0-unstable-2026-01-21";
+    version = "0.3.0-unstable-2026-04-16";
     src = fetchFromGitHub {
       owner = "sainnhe";
       repo = "everforest";
-      rev = "b03a03148c8b34c24c96960b93da9c8883d11f54";
-      hash = "sha256-9kx/uOWDdBZBffQYN0B0p9r/lLQGuxBr18kDcey+Hqk=";
+      rev = "aeef62ee97872d2557d25904d160ec93a4a355f8";
+      hash = "sha256-fkNyypxo1fm0rkV1CKayLLMHObsjgSI2nndhkpXHlFc=";
     };
     meta.homepage = "https://github.com/sainnhe/everforest/";
     meta.hydraPlatforms = [ ];
@@ -5252,7 +5252,7 @@ final: prev: {
 
   far-vim = buildVimPlugin {
     pname = "far.vim";
-    version = "0-unstable-2024-05-14";
+    version = "1-unstable-2024-05-14";
     src = fetchFromGitHub {
       owner = "brooth";
       repo = "far.vim";
@@ -5395,12 +5395,12 @@ final: prev: {
 
   firenvim = buildVimPlugin {
     pname = "firenvim";
-    version = "0.2.16-unstable-2025-09-30";
+    version = "0.2.16-unstable-2026-04-16";
     src = fetchFromGitHub {
       owner = "glacambre";
       repo = "firenvim";
-      rev = "a18ef908ac06b52ad9333b70e3e630b0a56ecb3d";
-      hash = "sha256-3uzx6zJqvNhyqHTwuE108BztSb7WB/2w5EpzvTyTHyU=";
+      rev = "b68449b92dfea73a54e4c8f2307fc244a3a574bd";
+      hash = "sha256-XjpCYydSFSTw0sDwVHS7paDejaP2JafOWrupuurfFgE=";
     };
     meta.homepage = "https://github.com/glacambre/firenvim/";
     meta.hydraPlatforms = [ ];
@@ -5513,11 +5513,11 @@ final: prev: {
 
   floobits-neovim = buildVimPlugin {
     pname = "floobits-neovim";
-    version = "3.4.4-unstable-2021-10-18";
+    version = "3.4.4";
     src = fetchFromGitHub {
       owner = "floobits";
       repo = "floobits-neovim";
-      rev = "dbfa051e4f097dfa3f46997a2019556a62861258";
+      tag = "3.4.4";
       hash = "sha256-la2C56Hi+6L54M1l6aAxfIxRjRkO6jt1w/84bEYJWf8=";
     };
     meta.homepage = "https://github.com/floobits/floobits-neovim/";
@@ -5526,11 +5526,11 @@ final: prev: {
 
   flow-nvim = buildVimPlugin {
     pname = "flow.nvim";
-    version = "3.0.0-unstable-2026-03-14";
+    version = "3.0.0";
     src = fetchFromGitHub {
       owner = "0xstepit";
       repo = "flow.nvim";
-      rev = "4863b14263a77f8efb79068f7078b6261c9cbda2";
+      tag = "v3.0.0";
       hash = "sha256-PH08FeZMvIXcE9/dfYxj4PiKwBzPCXWFAVOLSci0iNk=";
     };
     meta.homepage = "https://github.com/0xstepit/flow.nvim/";
@@ -5565,11 +5565,11 @@ final: prev: {
 
   flutter-tools-nvim = buildVimPlugin {
     pname = "flutter-tools.nvim";
-    version = "2.2.0-unstable-2026-01-14";
+    version = "2.2.0";
     src = fetchFromGitHub {
       owner = "nvim-flutter";
       repo = "flutter-tools.nvim";
-      rev = "677cc07c16e8b89999108d2ebeefcfc5f539b73c";
+      tag = "v2.2.0";
       hash = "sha256-deLOga7lpWbhjDuww0HhKWCvtPA17dgFtF5ZoYCDvLw=";
     };
     meta.homepage = "https://github.com/nvim-flutter/flutter-tools.nvim/";
@@ -5826,12 +5826,12 @@ final: prev: {
 
   garbage-day-nvim = buildVimPlugin {
     pname = "garbage-day.nvim";
-    version = "1.4.0-unstable-2026-02-25";
+    version = "1.4.0";
     src = fetchFromGitHub {
       owner = "Zeioth";
       repo = "garbage-day.nvim";
-      rev = "2fcc56556281de8ee871a5f3beb9db7ab747ef32";
-      hash = "sha256-GabA9whTRQpBbQjc5pyGGVnehBG2i+lwiqJLx31tTLE=";
+      tag = "v1.4.0";
+      hash = "sha256-T4zxIGuUzLcMeZvjBOFGh+Ms6fusQWlhlfuXcOA92xA=";
     };
     meta.homepage = "https://github.com/Zeioth/garbage-day.nvim/";
     meta.hydraPlatforms = [ ];
@@ -5891,11 +5891,11 @@ final: prev: {
 
   gentoo-syntax = buildVimPlugin {
     pname = "gentoo-syntax";
-    version = "16-unstable-2025-06-26";
+    version = "16";
     src = fetchFromGitHub {
       owner = "gentoo";
       repo = "gentoo-syntax";
-      rev = "1b3a81ec62e5c843245dc431be0fe072add7eca8";
+      tag = "v16";
       hash = "sha256-DGsfm52XLPnkWX9yRUkge7sQtfPZ3nxxQPSDArfO1h4=";
     };
     meta.homepage = "https://github.com/gentoo/gentoo-syntax/";
@@ -5956,12 +5956,12 @@ final: prev: {
 
   git-conflict-nvim = buildVimPlugin {
     pname = "git-conflict.nvim";
-    version = "2.1.0-unstable-2024-12-27";
+    version = "2.1.0";
     src = fetchFromGitHub {
       owner = "akinsho";
       repo = "git-conflict.nvim";
-      rev = "a1badcd070d176172940eb55d9d59029dad1c5a6";
-      hash = "sha256-CmSgmpg5K3ySXYrDjg8yTAojeLWJdSHP8uNVFyrkNhc=";
+      tag = "v2.1.0";
+      hash = "sha256-1t0kKxTGLuOvuRkoLgkoqMZpF+oKo8+gMsTdgPsSb+8=";
     };
     meta.homepage = "https://github.com/akinsho/git-conflict.nvim/";
     meta.hydraPlatforms = [ ];
@@ -5969,11 +5969,11 @@ final: prev: {
 
   git-dashboard-nvim = buildVimPlugin {
     pname = "git-dashboard-nvim";
-    version = "0.0.8-alpha-unstable-2025-01-02";
+    version = "0.0.8-alpha";
     src = fetchFromGitHub {
       owner = "juansalvatore";
       repo = "git-dashboard-nvim";
-      rev = "c54fa2faf8ebe1c4091cc0c17c840835534943a6";
+      tag = "v0.0.8-alpha";
       hash = "sha256-PsCaSFQs0N0rnRy4wY9tPJ4c4ILQuiCc8/gmdOkz6yw=";
     };
     meta.homepage = "https://github.com/juansalvatore/git-dashboard-nvim/";
@@ -5982,11 +5982,11 @@ final: prev: {
 
   git-dev-nvim = buildVimPlugin {
     pname = "git-dev.nvim";
-    version = "0.11.1-unstable-2026-04-13";
+    version = "0.11.1";
     src = fetchFromGitHub {
       owner = "moyiz";
       repo = "git-dev.nvim";
-      rev = "07aa02443879cd25d7bf3cb617dfb9aeecaf7d0c";
+      tag = "v0.11.1";
       hash = "sha256-pDz0IRlnnVHQ5G3Ga8I2wF8jDcF3hiyvMo5s5fwcV88=";
     };
     meta.homepage = "https://github.com/moyiz/git-dev.nvim/";
@@ -6008,11 +6008,11 @@ final: prev: {
 
   git-prompt-string-lualine-nvim = buildVimPlugin {
     pname = "git-prompt-string-lualine.nvim";
-    version = "1.0.2-unstable-2024-04-22";
+    version = "1.0.2";
     src = fetchFromGitHub {
       owner = "mikesmithgh";
       repo = "git-prompt-string-lualine.nvim";
-      rev = "5426ce15462abe4faf5cd76db7476b2686120fe9";
+      tag = "v1.0.2";
       hash = "sha256-BM1AEpIcOd5nr4N/ZoxK9NodiUbUuY9hw7n/wRTXzzk=";
     };
     meta.homepage = "https://github.com/mikesmithgh/git-prompt-string-lualine.nvim/";
@@ -6021,11 +6021,11 @@ final: prev: {
 
   git-worktree-nvim = buildVimPlugin {
     pname = "git-worktree.nvim";
-    version = "2.1.0-unstable-2025-02-15";
+    version = "2.1.0";
     src = fetchFromGitHub {
       owner = "polarmutex";
       repo = "git-worktree.nvim";
-      rev = "3ad8c17a3d178ac19be925284389c14114638ebb";
+      tag = "2.1.0";
       hash = "sha256-fnqJqQTNei+8Gk4vZ2hjRj8iHBXTZT15xp9FvhGB+BQ=";
     };
     meta.homepage = "https://github.com/polarmutex/git-worktree.nvim/";
@@ -6060,11 +6060,11 @@ final: prev: {
 
   gitignore-vim = buildVimPlugin {
     pname = "gitignore.vim";
-    version = "1.05-unstable-2014-03-16";
+    version = "1.05";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "gitignore.vim";
-      rev = "3ad6a15768945fd4fc1b013cec5d8c8e62c7bb87";
+      tag = "1.05";
       hash = "sha256-HVFP7Af4zzZZfAbMP47rjhgtWeAwnooZU2NhPjM04zk=";
     };
     meta.homepage = "https://github.com/vim-scripts/gitignore.vim/";
@@ -6306,12 +6306,12 @@ final: prev: {
 
   gruvbox-alabaster-nvim = buildVimPlugin {
     pname = "gruvbox-alabaster.nvim";
-    version = "0.1.3-unstable-2025-12-22";
+    version = "0.1.3";
     src = fetchFromGitHub {
       owner = "Xoconoch";
       repo = "gruvbox-alabaster.nvim";
-      rev = "80d79f9ecc85ef29f5164b51c1e7b0ced09c27d9";
-      hash = "sha256-I8SRwTMo6SnNjfofiwk9+PCu1w4GauR+dVpNeTL2/to=";
+      tag = "0.1.3";
+      hash = "sha256-zocBGqqQOBtymRviN1Ptfj6QJ6UI60UqQ11Me4kn/VA=";
     };
     meta.homepage = "https://github.com/Xoconoch/gruvbox-alabaster.nvim/";
     meta.hydraPlatforms = [ ];
@@ -6371,12 +6371,12 @@ final: prev: {
 
   gruvbox-material-nvim = buildVimPlugin {
     pname = "gruvbox-material.nvim";
-    version = "1.8.1-unstable-2026-04-10";
+    version = "1.8.1";
     src = fetchFromGitHub {
       owner = "f4z3r";
       repo = "gruvbox-material.nvim";
-      rev = "b1e6f194bcec3e839f2ae47d61cb9e08d522734e";
-      hash = "sha256-j8qczHmyL64FVSiQyZcxD5CKgbdXlEsoI/8vzzMoFuY=";
+      tag = "v1.8.1";
+      hash = "sha256-nNBV66GHG3Km92aWhFeo3HgjWQNdMQpIl4Kq08rEmPs=";
     };
     meta.homepage = "https://github.com/f4z3r/gruvbox-material.nvim/";
     meta.hydraPlatforms = [ ];
@@ -6410,11 +6410,11 @@ final: prev: {
 
   guard-nvim = buildVimPlugin {
     pname = "guard.nvim";
-    version = "2.7.0-unstable-2026-01-31";
+    version = "2.7.0";
     src = fetchFromGitHub {
       owner = "nvimdev";
       repo = "guard.nvim";
-      rev = "addb8d2f40662b8b62d60dd7d18f503beb2332e7";
+      tag = "v2.7.0";
       hash = "sha256-jd5EBHaTo3yMzv5mR+GC5IGk+QIHt4Xbi8N/URfyczU=";
     };
     meta.homepage = "https://github.com/nvimdev/guard.nvim/";
@@ -6436,12 +6436,12 @@ final: prev: {
 
   guihua-lua = buildVimPlugin {
     pname = "guihua.lua";
-    version = "0.1-unstable-2026-04-01";
+    version = "0.1-unstable-2026-04-10";
     src = fetchFromGitHub {
       owner = "ray-x";
       repo = "guihua.lua";
-      rev = "c4f1b5ee1a66dbcef0b2c5ee26e42b9757684f61";
-      hash = "sha256-rl2Tp9ykVwNHldYQIwtIjgWx1RVFeYe4Feyhdf2bK34=";
+      rev = "d178056728548ed8a99cce94de47b7500bd6889a";
+      hash = "sha256-GkSUwoDHFu615eTRaN2hjZJPxWe+77JqO8mEJ2YsIgw=";
     };
     meta.homepage = "https://github.com/ray-x/guihua.lua/";
     meta.hydraPlatforms = [ ];
@@ -6618,11 +6618,11 @@ final: prev: {
 
   headhunter-nvim = buildVimPlugin {
     pname = "headhunter.nvim";
-    version = "1.3.0-unstable-2025-10-21";
+    version = "1.3.0";
     src = fetchFromGitHub {
       owner = "StackInTheWild";
       repo = "headhunter.nvim";
-      rev = "de8b66662e9c5309b133708d30b08a6d180a7cfd";
+      tag = "v1.3.0";
       hash = "sha256-//wRcgbj9VhASi379ahD+aWRxwuX4h/4xsDgQln3nHM=";
     };
     meta.homepage = "https://github.com/StackInTheWild/headhunter.nvim/";
@@ -6631,11 +6631,11 @@ final: prev: {
 
   headlines-nvim = buildVimPlugin {
     pname = "headlines.nvim";
-    version = "5.0.0-unstable-2024-09-13";
+    version = "5.0.0";
     src = fetchFromGitHub {
       owner = "lukas-reineke";
       repo = "headlines.nvim";
-      rev = "bf17c96a836ea27c0a7a2650ba385a7783ed322e";
+      tag = "v5.0.0";
       hash = "sha256-LWYYVnLZgw6DhO/n0rclQVnon5TvyQVUGb2smaBzcPg=";
     };
     meta.homepage = "https://github.com/lukas-reineke/headlines.nvim/";
@@ -6644,11 +6644,11 @@ final: prev: {
 
   heirline-nvim = buildVimPlugin {
     pname = "heirline.nvim";
-    version = "1.0.8-unstable-2025-05-23";
+    version = "1.0.8";
     src = fetchFromGitHub {
       owner = "rebelot";
       repo = "heirline.nvim";
-      rev = "fae936abb5e0345b85c3a03ecf38525b0828b992";
+      tag = "v1.0.8";
       hash = "sha256-kHoaeULWI+NrLp0am0DSKRKeA1vZIg4pt5NxZuFUDvY=";
     };
     meta.homepage = "https://github.com/rebelot/heirline.nvim/";
@@ -6775,11 +6775,11 @@ final: prev: {
 
   hmts-nvim = buildVimPlugin {
     pname = "hmts.nvim";
-    version = "1.3.0-unstable-2025-06-11";
+    version = "1.3.0";
     src = fetchFromGitHub {
       owner = "calops";
       repo = "hmts.nvim";
-      rev = "a32cd413f7d0a69d7f3d279c631f20cb117c8d30";
+      tag = "v1.3.0";
       hash = "sha256-j/RFJgCbaH+V2K20RrQbsz0bzpN8Z6YAKzZMABYg/OU=";
     };
     meta.homepage = "https://github.com/calops/hmts.nvim/";
@@ -6827,12 +6827,12 @@ final: prev: {
 
   hotpot-nvim = buildVimPlugin {
     pname = "hotpot.nvim";
-    version = "2.1.0-unstable-2026-04-08";
+    version = "2.1.1";
     src = fetchFromGitHub {
       owner = "rktjmp";
       repo = "hotpot.nvim";
-      rev = "445ab013c73f48b75cb634be963da8481a97a056";
-      hash = "sha256-xXfmpvCYf8+qCWjW4dTBki9TjFqmzjE0K+CMsG8BdIk=";
+      tag = "v2.1.1";
+      hash = "sha256-hgCEl1D24kHOe3lLlw3rzjEeLLoHsGr3Erm5cv+ISnY=";
     };
     meta.homepage = "https://github.com/rktjmp/hotpot.nvim/";
     meta.hydraPlatforms = [ ];
@@ -6892,7 +6892,7 @@ final: prev: {
 
   hurl-nvim = buildVimPlugin {
     pname = "hurl.nvim";
-    version = "0-unstable-2025-09-16";
+    version = "2.2.0-unstable-2025-09-16";
     src = fetchFromGitHub {
       owner = "jellydn";
       repo = "hurl.nvim";
@@ -6905,12 +6905,12 @@ final: prev: {
 
   hydra-nvim = buildVimPlugin {
     pname = "hydra.nvim";
-    version = "1.0.3-unstable-2025-05-03";
+    version = "1.0.3";
     src = fetchFromGitHub {
       owner = "nvimtools";
       repo = "hydra.nvim";
-      rev = "8c4a9f621ec7cdc30411a1f3b6d5eebb12b469dc";
-      hash = "sha256-lYwl4wrVsCq1JVbkDyq1lB1hBGrz+XtQ9DQWIQ6lkyg=";
+      tag = "v1.0.3";
+      hash = "sha256-GwsitCPMLkTJrjdIyrfzt8wqgHY/aJLNiHzdUBIOrY0=";
     };
     meta.homepage = "https://github.com/nvimtools/hydra.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7048,12 +7048,12 @@ final: prev: {
 
   incline-nvim = buildVimPlugin {
     pname = "incline.nvim";
-    version = "0.1.0-unstable-2025-12-18";
+    version = "0.1.0";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "incline.nvim";
-      rev = "8b54c59bcb23366645ae10edca6edfb9d3a0853e";
-      hash = "sha256-aOkmH3j1F6Hqxb7ug/fxlj/rhCzhzC8gORdJmetjhoQ=";
+      tag = "v0.1.0";
+      hash = "sha256-2qXhaaTpw8HTAGoD+Fe/ZQkDqRHQK0IMANDop+fwAY8=";
     };
     meta.homepage = "https://github.com/b0o/incline.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7100,11 +7100,11 @@ final: prev: {
 
   indent-blankline-nvim = buildVimPlugin {
     pname = "indent-blankline.nvim";
-    version = "3.9.1-unstable-2026-02-17";
+    version = "3.9.1";
     src = fetchFromGitHub {
       owner = "lukas-reineke";
       repo = "indent-blankline.nvim";
-      rev = "d28a3f70721c79e3c5f6693057ae929f3d9c0a03";
+      tag = "v3.9.1";
       hash = "sha256-Vc79ff416uJFqKH8zlM1y208SxaQGpQPqGVbiz5Vflg=";
     };
     meta.homepage = "https://github.com/lukas-reineke/indent-blankline.nvim/";
@@ -7126,11 +7126,11 @@ final: prev: {
 
   indent-tools-nvim = buildVimPlugin {
     pname = "indent-tools.nvim";
-    version = "0.5.2-unstable-2026-01-23";
+    version = "0.5.2";
     src = fetchFromGitHub {
       owner = "arsham";
       repo = "indent-tools.nvim";
-      rev = "9b6a33be70c72da562c83d1e741ebe1ce6c20a3c";
+      tag = "v0.5.2";
       hash = "sha256-jJOG6t18egq1uDGegDKvbz9NGmqiuHg7b2EyJZh3TMM=";
     };
     meta.homepage = "https://github.com/arsham/indent-tools.nvim/";
@@ -7295,11 +7295,11 @@ final: prev: {
 
   jdaddy-vim = buildVimPlugin {
     pname = "jdaddy.vim";
-    version = "1.0-unstable-2014-02-22";
+    version = "1.0";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "jdaddy.vim";
-      rev = "3e44c2e6d22e2d6fc94863379b5b4f5424537321";
+      tag = "1.0";
       hash = "sha256-698DMT3pdIYz0Y3vEg1ohcGvRARwJ9k+xm/o7NwSAbI=";
     };
     meta.homepage = "https://github.com/vim-scripts/jdaddy.vim/";
@@ -7308,11 +7308,11 @@ final: prev: {
 
   jdd-nvim = buildVimPlugin {
     pname = "jdd.nvim";
-    version = "0.2.0-unstable-2025-07-04";
+    version = "0.2.0";
     src = fetchFromGitHub {
       owner = "mahyarmirrashed";
       repo = "jdd.nvim";
-      rev = "468bb25402cbdd87b904f5ee4324a659c60c1a79";
+      tag = "v0.2.0";
       hash = "sha256-8sGu6i1fJNASWYtzqB+OPe3sny2jNmVCI0WPwCl6SnU=";
     };
     meta.homepage = "https://github.com/mahyarmirrashed/jdd.nvim/";
@@ -7348,11 +7348,11 @@ final: prev: {
 
   jellybeans-vim = buildVimPlugin {
     pname = "jellybeans.vim";
-    version = "1.7-unstable-2019-06-22";
+    version = "1.7";
     src = fetchFromGitHub {
       owner = "nanotech";
       repo = "jellybeans.vim";
-      rev = "ef83bf4dc8b3eacffc97bf5c96ab2581b415c9fa";
+      tag = "v1.7";
       hash = "sha256-X+37Mlyt6+ZwfYlt4ZtdHPXDgcKtiXlUoUPZVb58w/8=";
     };
     meta.homepage = "https://github.com/nanotech/jellybeans.vim/";
@@ -7374,11 +7374,11 @@ final: prev: {
 
   jj-nvim = buildVimPlugin {
     pname = "jj.nvim";
-    version = "0.5.0-unstable-2026-04-07";
+    version = "0.6.0";
     src = fetchFromGitHub {
       owner = "NicolasGB";
       repo = "jj.nvim";
-      rev = "2dbe2c73c599a29e86e4123b42e430828b1f01d9";
+      tag = "v0.6.0";
       hash = "sha256-hoU+DenrgxNwvLNmDtIsJ5yB5fhRjDRPOOL8WW9bpZM=";
     };
     meta.homepage = "https://github.com/NicolasGB/jj.nvim/";
@@ -7529,12 +7529,12 @@ final: prev: {
 
   kitty-scrollback-nvim = buildVimPlugin {
     pname = "kitty-scrollback.nvim";
-    version = "9.0.1-unstable-2026-03-22";
+    version = "9.0.1";
     src = fetchFromGitHub {
       owner = "mikesmithgh";
       repo = "kitty-scrollback.nvim";
-      rev = "9342a0e0e5556ce0b7f9dc41c4bdd39ae9dc85dd";
-      hash = "sha256-c6OgxDZTBeCP3lIgEq1ctLFOzaKC5tZXnd/nUrthEm4=";
+      tag = "v9.0.1";
+      hash = "sha256-QtES9qKa4eVOP0CLr4VkI5lIkoii1mVDHtaegkjN8DU=";
     };
     meta.homepage = "https://github.com/mikesmithgh/kitty-scrollback.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7581,12 +7581,12 @@ final: prev: {
 
   koda-nvim = buildVimPlugin {
     pname = "koda.nvim";
-    version = "2.10.0-unstable-2026-04-15";
+    version = "2.10.1";
     src = fetchFromGitHub {
       owner = "oskarnurm";
       repo = "koda.nvim";
-      rev = "649b22865bacc481d381237e0a6fb1de6ee055b4";
-      hash = "sha256-KSDtodNiup4wzumfJbfcm5LYAqcOW8ZZSbbBHozVJow=";
+      tag = "v2.10.1";
+      hash = "sha256-qUMAudof+WhyBuHJ0O8LcBOPybJAEVXYAmdIcHK2gP4=";
     };
     meta.homepage = "https://github.com/oskarnurm/koda.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7620,11 +7620,11 @@ final: prev: {
 
   kulala-nvim = buildVimPlugin {
     pname = "kulala.nvim";
-    version = "5.3.4-unstable-2026-02-08";
+    version = "5.3.4";
     src = fetchFromGitHub {
       owner = "mistweaverco";
       repo = "kulala.nvim";
-      rev = "6656c9d332735ca6a27725e0fb45a1715c4372d9";
+      tag = "v5.3.4";
       hash = "sha256-yA7ooPASC59FuwzB2xZyG6LsXpHHQ+fqtE/4odEjGx4=";
       fetchSubmodules = true;
     };
@@ -7712,12 +7712,12 @@ final: prev: {
 
   lazy-nvim = buildVimPlugin {
     pname = "lazy.nvim";
-    version = "11.17.5-unstable-2025-12-17";
+    version = "11.17.5";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "lazy.nvim";
-      rev = "306a05526ada86a7b30af95c5cc81ffba93fef97";
-      hash = "sha256-5A4kducPwKb5fKX4oSUFvo898P0dqfsqqLxFaXBsbQY=";
+      tag = "v11.17.5";
+      hash = "sha256-h5404njTAfqMJFQ3MAr2PWSbV81eS4aIs0cxAXkT0EM=";
     };
     meta.homepage = "https://github.com/folke/lazy.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7738,11 +7738,11 @@ final: prev: {
 
   lazydocker-nvim = buildVimPlugin {
     pname = "lazydocker.nvim";
-    version = "2.3.0-unstable-2025-08-24";
+    version = "2.3.0";
     src = fetchFromGitHub {
       owner = "crnvl96";
       repo = "lazydocker.nvim";
-      rev = "b69ff84a6223de39d34a150b980d3b9ef19549fb";
+      tag = "v2.3.0";
       hash = "sha256-KMaUWGXRbbx1k1VdOgy+iSCDB20WNIjJETd5XOoVTJU=";
     };
     meta.homepage = "https://github.com/crnvl96/lazydocker.nvim/";
@@ -7777,12 +7777,12 @@ final: prev: {
 
   lean-nvim = buildVimPlugin {
     pname = "lean.nvim";
-    version = "2025.10.1-unstable-2026-04-15";
+    version = "2025.10.1-unstable-2026-04-19";
     src = fetchFromGitHub {
       owner = "Julian";
       repo = "lean.nvim";
-      rev = "6876abd06efb6789081b9f4a3e81503ce07b3c6c";
-      hash = "sha256-VKuL3wUQFlD9NRyRmBScQbx2lh/9+EdJsmIyRzMJBkA=";
+      rev = "1be79c2c60c24bc5e4ac31d4c25bbae533a8bc8f";
+      hash = "sha256-UwVXVulNayx9vJijgFQullXM9JUjUCXtNd7EKp1P9u4=";
     };
     meta.homepage = "https://github.com/Julian/lean.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7841,12 +7841,12 @@ final: prev: {
 
   legendary-nvim = buildVimPlugin {
     pname = "legendary.nvim";
-    version = "2.13.13-unstable-2025-03-20";
+    version = "2.13.13";
     src = fetchFromGitHub {
       owner = "mrjones2014";
       repo = "legendary.nvim";
-      rev = "6de819bc285eb8c420e49e82c21d5bb696b5a727";
-      hash = "sha256-4UKfVauzOlSEVswdnB08b6CLISzgf/3pQ/hrSbk/6AU=";
+      tag = "v2.13.13";
+      hash = "sha256-C+j5CWSGKgyHzb8R6rJOg2KZ1a6JZsWHuNmNLsv4e44=";
     };
     meta.homepage = "https://github.com/mrjones2014/legendary.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7867,12 +7867,12 @@ final: prev: {
 
   lensline-nvim = buildVimPlugin {
     pname = "lensline.nvim";
-    version = "2.0.0-unstable-2026-01-17";
+    version = "2.1.0";
     src = fetchFromGitHub {
       owner = "oribarilan";
       repo = "lensline.nvim";
-      rev = "bc14529d2d04804d65a73d0fb3bca50132902d3b";
-      hash = "sha256-WNtb2m2FXtb8i7l5Vgb+Chg6ZDteLDJUR5QCiFKI6r0=";
+      tag = "v2.1.0";
+      hash = "sha256-U2rZ+Kol2Up1a2kBBFWcIdV5xwl4WwdKe4E8A2EaOG4=";
     };
     meta.homepage = "https://github.com/oribarilan/lensline.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7932,11 +7932,11 @@ final: prev: {
 
   lh-brackets = buildVimPlugin {
     pname = "lh-brackets";
-    version = "3.6.0-unstable-2024-08-29";
+    version = "3.6.0";
     src = fetchFromGitHub {
       owner = "LucHermitte";
       repo = "lh-brackets";
-      rev = "40af9b67424003a03e8384eab81256bfe535db0b";
+      tag = "3.6.0";
       hash = "sha256-lBR5BU2aJJaI9LlwUDDy0lLKX7D/oUSzLohJmFvdfWk=";
     };
     meta.homepage = "https://github.com/LucHermitte/lh-brackets/";
@@ -8179,12 +8179,12 @@ final: prev: {
 
   live-preview-nvim = buildVimPlugin {
     pname = "live-preview.nvim";
-    version = "0.9.6-unstable-2026-03-05";
+    version = "0.9.6";
     src = fetchFromGitHub {
       owner = "brianhuster";
       repo = "live-preview.nvim";
-      rev = "c1fcf75c5f9c9c01dd392852de44204b60f1b5b1";
-      hash = "sha256-8R4WNFKMz72MoycBK736A5YC8NH1K8TBea2Px4udGZ8=";
+      tag = "v0.9.6";
+      hash = "sha256-7EKKcpth1/hW4qgeVQm+6RnG6HKb6wnA1VsBSUO0PEI=";
     };
     meta.homepage = "https://github.com/brianhuster/live-preview.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8205,11 +8205,11 @@ final: prev: {
 
   live-share-nvim = buildVimPlugin {
     pname = "live-share.nvim";
-    version = "2.1.0-unstable-2026-04-14";
+    version = "2.1.0";
     src = fetchFromGitHub {
       owner = "azratul";
       repo = "live-share.nvim";
-      rev = "71360fdcee2e517ac5db92e8260ec3d7e25065dd";
+      tag = "v2.1.0";
       hash = "sha256-TxjS68iaat+zgpF4L7Wp7y7PgW4mrc6MrvxxQBK3zsk=";
     };
     meta.homepage = "https://github.com/azratul/live-share.nvim/";
@@ -8244,12 +8244,12 @@ final: prev: {
 
   lsp-colors-nvim = buildVimPlugin {
     pname = "lsp-colors.nvim";
-    version = "1.0.0-unstable-2023-02-27";
+    version = "1.0.0";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "lsp-colors.nvim";
-      rev = "2bbe7541747fd339bdd8923fc45631a09bb4f1e5";
-      hash = "sha256-fPCwzKojUnHjeqsSZu5akO4QMan4ApzGyMWLRsF9um4=";
+      tag = "v1.0.0";
+      hash = "sha256-+qVJb3u3DqFn4p2K74xQPfFzR9/KH4r7oPEndW2wuMQ=";
     };
     meta.homepage = "https://github.com/folke/lsp-colors.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8270,12 +8270,12 @@ final: prev: {
 
   lsp-format-nvim = buildVimPlugin {
     pname = "lsp-format.nvim";
-    version = "2.7.2-unstable-2025-05-08";
+    version = "2.7.2";
     src = fetchFromGitHub {
       owner = "lukas-reineke";
       repo = "lsp-format.nvim";
-      rev = "42d1d3e407c846d95f84ea3767e72ed6e08f7495";
-      hash = "sha256-OnKwqbYzWFrYPQDnj+HV8hd9QQb88XLBmQmMjpp8Fgk=";
+      tag = "v2.7.2";
+      hash = "sha256-x++L67u2mE95Zeh+ZIh6mJa+ZfMm6/5JLtHZmC/EVR4=";
     };
     meta.homepage = "https://github.com/lukas-reineke/lsp-format.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8335,12 +8335,12 @@ final: prev: {
 
   lsp-zero-nvim = buildVimPlugin {
     pname = "lsp-zero.nvim";
-    version = "0-unstable-2025-04-10";
+    version = "0-unstable-2025-07-08";
     src = fetchFromGitHub {
       owner = "VonHeikemen";
       repo = "lsp-zero.nvim";
-      rev = "77550f2f6cbf0959ef1583d845661af075f3442b";
-      hash = "sha256-XWijTsHqIuT+X8mPrVrogtrNhv1Qnm1pIUG3kskUfjE=";
+      rev = "d388e2b71834c826e61a3eba48caec53d7602510";
+      hash = "sha256-CTLsXtY/89l1zV+Y09mhThx0PEEG5KhoOw1X4f4frtc=";
     };
     meta.homepage = "https://github.com/VonHeikemen/lsp-zero.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8451,12 +8451,12 @@ final: prev: {
 
   lua-async = buildVimPlugin {
     pname = "lua-async";
-    version = "1.1.0-unstable-2024-03-31";
+    version = "1.1.0";
     src = fetchFromGitHub {
       owner = "nvim-java";
       repo = "lua-async";
-      rev = "652d94df34e97abe2d4a689edbc4270e7ead1a98";
-      hash = "sha256-SB+gmBfF3AKZyktOmPaR9CRyTyCYz2jlrxi+jgBI/Eo=";
+      tag = "v1.1.0";
+      hash = "sha256-RxesT6jAX4H7SrmQPqV0wKs5qCkFMBXzQWDl2ToHqSs=";
     };
     meta.homepage = "https://github.com/nvim-java/lua-async/";
     meta.hydraPlatforms = [ ];
@@ -8555,12 +8555,12 @@ final: prev: {
 
   maple-nvim = buildVimPlugin {
     pname = "maple.nvim";
-    version = "0.2.0-unstable-2026-02-24";
+    version = "0.2.0";
     src = fetchFromGitHub {
       owner = "forest-nvim";
       repo = "maple.nvim";
-      rev = "eb7ad5a75601336f3ffa8d3ebf76ca6cfda1a076";
-      hash = "sha256-/+8vcQq1jsjBZeygKxoAqSYvrZGUQ9o8G3wQWF0t+YA=";
+      tag = "v0.2.0";
+      hash = "sha256-iejN+W0pWyjaS0q+EJKnbvMiIiYHrJ2K1Jl6mLjcWQM=";
     };
     meta.homepage = "https://github.com/forest-nvim/maple.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8568,12 +8568,12 @@ final: prev: {
 
   mark-radar-nvim = buildVimPlugin {
     pname = "mark-radar.nvim";
-    version = "0-unstable-2026-04-08";
+    version = "0-unstable-2026-04-17";
     src = fetchFromGitHub {
       owner = "winston0410";
       repo = "mark-radar.nvim";
-      rev = "4e1ca9029df6818bba5137135af5386787734e07";
-      hash = "sha256-Y6meoBU1OCu28G2n6vVrc2TBTpL2H5dp+qCpx3dB/E8=";
+      rev = "e0311901367e01382d5251fc0b881c6d4df1ee1a";
+      hash = "sha256-1rkEC4+EQSG5wmos2Pvw9GYU7HTiysL85AhBxoyXmKc=";
     };
     meta.homepage = "https://github.com/winston0410/mark-radar.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8581,12 +8581,12 @@ final: prev: {
 
   markdoc-nvim = buildVimPlugin {
     pname = "markdoc.nvim";
-    version = "1.1.0-unstable-2025-11-14";
+    version = "1.1.0";
     src = fetchFromGitHub {
       owner = "OXY2DEV";
       repo = "markdoc.nvim";
-      rev = "12607a127ba7c3890c3ab6e7b2a60f65b6d6d3ec";
-      hash = "sha256-e9axO9oIrMHzmr4QFfwFI36ksf0NAKH/0WUSSRz1Eb4=";
+      tag = "v1.1.0";
+      hash = "sha256-4n9Btas7GtHMrfNNE2IX2Gm2QOoTE4rHB35w5pAbicQ=";
     };
     meta.homepage = "https://github.com/OXY2DEV/markdoc.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8646,12 +8646,12 @@ final: prev: {
 
   markview-nvim = buildVimPlugin {
     pname = "markview.nvim";
-    version = "28.1.0-unstable-2026-04-15";
+    version = "28.1.0";
     src = fetchFromGitHub {
       owner = "OXY2DEV";
       repo = "markview.nvim";
-      rev = "5a890277ba7edd7823d20f4d0525132d277aea9a";
-      hash = "sha256-QdwGRlOcjODbznNCMNIVbVYwhEh1xvfsyHYgOxilEJo=";
+      tag = "v28.1.0";
+      hash = "sha256-O0si5VWfC2ijySL6jgQU2pfUF1M+FjPpCgSis3zPjmM=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/OXY2DEV/markview.nvim/";
@@ -8699,12 +8699,12 @@ final: prev: {
 
   mason-nvim-dap-nvim = buildVimPlugin {
     pname = "mason-nvim-dap.nvim";
-    version = "2.5.2-unstable-2025-10-20";
+    version = "2.5.2";
     src = fetchFromGitHub {
       owner = "jay-babu";
       repo = "mason-nvim-dap.nvim";
-      rev = "9a10e096703966335bd5c46c8c875d5b0690dade";
-      hash = "sha256-DtT/FFFJX5PcNJjZUCbWumVROEh+cojlEqB/Hquy9+s=";
+      tag = "v2.5.2";
+      hash = "sha256-y1heAB1HCntH4m5wITMejVQW0XxfmxjE/ZBZHrMNges=";
     };
     meta.homepage = "https://github.com/jay-babu/mason-nvim-dap.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8764,7 +8764,7 @@ final: prev: {
 
   mattn-calendar-vim = buildVimPlugin {
     pname = "mattn-calendar-vim";
-    version = "0-unstable-2026-04-08";
+    version = "7ish-unstable-2026-04-08";
     src = fetchFromGitHub {
       owner = "mattn";
       repo = "calendar-vim";
@@ -8777,11 +8777,11 @@ final: prev: {
 
   mayansmoke = buildVimPlugin {
     pname = "mayansmoke";
-    version = "2.0-unstable-2010-10-18";
+    version = "2.0";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "mayansmoke";
-      rev = "168883af7aec05f139af251f47eadd5dfb802c9d";
+      tag = "2.0";
       hash = "sha256-7WaBHHQj7d/y4y3jLbE2HJ3XRXtEzY5wcKdrE4+frPc=";
     };
     meta.homepage = "https://github.com/vim-scripts/mayansmoke/";
@@ -8816,11 +8816,11 @@ final: prev: {
 
   melange-nvim = buildVimPlugin {
     pname = "melange-nvim";
-    version = "2025-07-10-unstable-2025-06-16";
+    version = "2025-07-10";
     src = fetchFromGitHub {
       owner = "savq";
       repo = "melange-nvim";
-      rev = "ce42f6b629beeaa00591ba73a77d3eeac4cf28ce";
+      tag = "2025-07-10";
       hash = "sha256-4WeIgkbc9RxGB8NqLc/Z12OxtK+v8qbQ03T1pjJ3HAE=";
     };
     meta.homepage = "https://github.com/savq/melange-nvim/";
@@ -9037,12 +9037,12 @@ final: prev: {
 
   mini-completion = buildVimPlugin {
     pname = "mini.completion";
-    version = "0.17.0-unstable-2026-04-14";
+    version = "0.17.0-unstable-2026-04-17";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.completion";
-      rev = "ffbdb06d2fa6a3fcef3891108bb38e33223b27a7";
-      hash = "sha256-gDRXFxRy9+5zz2JkgMcPJIZrRrhzEcMwMOkYQ/Y/AY4=";
+      rev = "e934b46f6471a3bd0cd37fc06d0df198b9711882";
+      hash = "sha256-h7IUnYdqjVHldagQXCmC7UI8oO4+2fmtFfdCln1pa6A=";
     };
     meta.homepage = "https://github.com/nvim-mini/mini.completion/";
     meta.hydraPlatforms = [ ];
@@ -9115,7 +9115,7 @@ final: prev: {
 
   mini-files = buildVimPlugin {
     pname = "mini.files";
-    version = "0-unstable-2026-04-09";
+    version = "0.17.0-unstable-2026-04-09";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.files";
@@ -9154,12 +9154,12 @@ final: prev: {
 
   mini-hipatterns = buildVimPlugin {
     pname = "mini.hipatterns";
-    version = "0.17.0-unstable-2026-04-03";
+    version = "0.17.0-unstable-2026-04-17";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.hipatterns";
-      rev = "a3ffba45e4119917b254c372df82e79f7d8c4aad";
-      hash = "sha256-mHwVLqyvmt7Cw4qZ+iVHK3ODtsaoZ4XUVcEwiNieTxk=";
+      rev = "9eff319bbe66adfaf781a0d0e174baa08ba94909";
+      hash = "sha256-As3KIoOPhm/KAVOp0Gw1hPIOB7sI47nu2am+4gpPyo4=";
     };
     meta.homepage = "https://github.com/nvim-mini/mini.hipatterns/";
     meta.hydraPlatforms = [ ];
@@ -9297,12 +9297,12 @@ final: prev: {
 
   mini-nvim = buildVimPlugin {
     pname = "mini.nvim";
-    version = "0.17.0-unstable-2026-04-14";
+    version = "0.17.0-unstable-2026-04-17";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.nvim";
-      rev = "27a3e747a4e603b4121f5759e74020430ec7b7d5";
-      hash = "sha256-MaMhaF5pbF9ob4qEDz9TXOxjYmjIr/5pmWzluS9B4r0=";
+      rev = "418ef4930ddabe80f449c6f1323f8b6abb172d1c";
+      hash = "sha256-bHEFu4XZI9QHP41h11sSNgRG43PDSkdgTyzmJt64gLk=";
     };
     meta.homepage = "https://github.com/nvim-mini/mini.nvim/";
     meta.hydraPlatforms = [ ];
@@ -9349,12 +9349,12 @@ final: prev: {
 
   mini-sessions = buildVimPlugin {
     pname = "mini.sessions";
-    version = "0.17.0-unstable-2026-04-03";
+    version = "0.17.0-unstable-2026-04-16";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.sessions";
-      rev = "2e419949f6846871b3b87bcd7c418b0d1f0ad68a";
-      hash = "sha256-PDR6SG8n4x4GBH8swI0xFh4oGSVSWxVm58XOljpakDo=";
+      rev = "c96a1d1284b37ba2431092981a9d58f8c71a4fc3";
+      hash = "sha256-y/aHihPEBQazmeQVj/5kAlbeapBACERk2jUnBQNS3SM=";
     };
     meta.homepage = "https://github.com/nvim-mini/mini.sessions/";
     meta.hydraPlatforms = [ ];
@@ -9479,12 +9479,12 @@ final: prev: {
 
   minuet-ai-nvim = buildVimPlugin {
     pname = "minuet-ai.nvim";
-    version = "0.8.0-unstable-2026-04-15";
+    version = "0.8.0-unstable-2026-04-18";
     src = fetchFromGitHub {
       owner = "milanglacier";
       repo = "minuet-ai.nvim";
-      rev = "fbd2f59ec334b277ae27c4cd9587533c6e3eafd7";
-      hash = "sha256-7GapBurUJ8InGNWsWLozLzcYI9zM+O8wOILNJStmWhg=";
+      rev = "ee03326381c93f6417fa66aeb2ca85a26c0706e7";
+      hash = "sha256-41vUpNnyKdc4MvOyFVSAgR1/EEjHgKNixAWXaLdMbsQ=";
     };
     meta.homepage = "https://github.com/milanglacier/minuet-ai.nvim/";
     meta.hydraPlatforms = [ ];
@@ -9557,11 +9557,11 @@ final: prev: {
 
   modus-themes-nvim = buildVimPlugin {
     pname = "modus-themes.nvim";
-    version = "1.4.3-unstable-2026-03-22";
+    version = "1.4.3";
     src = fetchFromGitHub {
       owner = "miikanissi";
       repo = "modus-themes.nvim";
-      rev = "17a64464c27c1be605adca13dbe48f2f402fe107";
+      tag = "v1.4.3";
       hash = "sha256-5w1a8ISBM90bwajkAupBFXoucHat+lQsyD5Rr0e2SKY=";
     };
     meta.homepage = "https://github.com/miikanissi/modus-themes.nvim/";
@@ -9609,11 +9609,11 @@ final: prev: {
 
   monokai-pro-nvim = buildVimPlugin {
     pname = "monokai-pro.nvim";
-    version = "2.1.1-unstable-2026-02-02";
+    version = "2.1.1";
     src = fetchFromGitHub {
       owner = "loctvl842";
       repo = "monokai-pro.nvim";
-      rev = "d8884d4473667c48bd17a68d08383d38839136a3";
+      tag = "v2.1.1";
       hash = "sha256-G8qGIUD2NivfJw016bKk67VEJzOitUZIk8o8k2WTt5w=";
     };
     meta.homepage = "https://github.com/loctvl842/monokai-pro.nvim/";
@@ -9973,12 +9973,12 @@ final: prev: {
 
   neo-tree-nvim = buildVimPlugin {
     pname = "neo-tree.nvim";
-    version = "3.40.0-unstable-2026-04-11";
+    version = "2.71";
     src = fetchFromGitHub {
       owner = "nvim-neo-tree";
       repo = "neo-tree.nvim";
-      rev = "aa3500f7038a32ed4b0b765cd458b9c429062cac";
-      hash = "sha256-Na8id36cCmZON9aBzwJaua4NsRaXCfsM0KKi9QZPMnc=";
+      tag = "v2.71";
+      hash = "sha256-w4D+iq1/su5LtCsknvGB6wDlohx2WVm0iRvKagL4H5E=";
     };
     meta.homepage = "https://github.com/nvim-neo-tree/neo-tree.nvim/";
     meta.hydraPlatforms = [ ];
@@ -9986,7 +9986,7 @@ final: prev: {
 
   neocomplete-vim = buildVimPlugin {
     pname = "neocomplete.vim";
-    version = "0-unstable-2023-05-18";
+    version = "2.1-unstable-2023-05-18";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "neocomplete.vim";
@@ -10038,12 +10038,12 @@ final: prev: {
 
   neodev-nvim = buildVimPlugin {
     pname = "neodev.nvim";
-    version = "3.0.0-unstable-2024-07-06";
+    version = "3.0.0";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "neodev.nvim";
-      rev = "46aa467dca16cf3dfe27098042402066d2ae242d";
-      hash = "sha256-hOjzlo/IqmV8tYjGwfmcCPEmHYsWnEIwtHZdhpwA1kM=";
+      tag = "v3.0.0";
+      hash = "sha256-JRipsm9ngXM+f0gnlVvdV2EXkSMKi1o7kJVehzg/0tE=";
     };
     meta.homepage = "https://github.com/folke/neodev.nvim/";
     meta.hydraPlatforms = [ ];
@@ -10077,12 +10077,12 @@ final: prev: {
 
   neogit = buildVimPlugin {
     pname = "neogit";
-    version = "3.0.0-unstable-2026-04-08";
+    version = "3.0.0-unstable-2026-04-17";
     src = fetchFromGitHub {
       owner = "NeogitOrg";
       repo = "neogit";
-      rev = "e06745228600a585b88726fc9fba44a373c15a47";
-      hash = "sha256-tBmRZwBoUfJyTcPbqS/Vm7Ww0JE2wLgQ7e6o+1Fxei0=";
+      rev = "e906fce7e44ae562f06345be99a7db02f8315236";
+      hash = "sha256-/uIp7X8drHFQT8DNuiSxFGga71HUY59PCSTguyJvaeo=";
     };
     meta.homepage = "https://github.com/NeogitOrg/neogit/";
     meta.hydraPlatforms = [ ];
@@ -10116,12 +10116,12 @@ final: prev: {
 
   neomodern-nvim = buildVimPlugin {
     pname = "neomodern.nvim";
-    version = "2.0.2-unstable-2026-04-13";
+    version = "2.0.2-unstable-2026-04-17";
     src = fetchFromGitHub {
       owner = "casedami";
       repo = "neomodern.nvim";
-      rev = "5e6ed2cfa6c909acb20ca185276015c112211576";
-      hash = "sha256-RS7QuznH23qeoacik6pTxI5fsU2+K7wiuu8oJ07ZocE=";
+      rev = "d41469578922a23d75a0d9e8deef1e34837230a6";
+      hash = "sha256-w/RIZYOTkDoM5gbB2T0GiPlvT1nTrTFOHwSkoo0uJ24=";
     };
     meta.homepage = "https://github.com/casedami/neomodern.nvim/";
     meta.hydraPlatforms = [ ];
@@ -10220,7 +10220,7 @@ final: prev: {
 
   neosnippet-vim = buildVimPlugin {
     pname = "neosnippet.vim";
-    version = "0-unstable-2023-07-23";
+    version = "4.2-unstable-2023-07-23";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "neosnippet.vim";
@@ -10352,11 +10352,11 @@ final: prev: {
 
   neotest-golang = buildVimPlugin {
     pname = "neotest-golang";
-    version = "2.8.0-unstable-2026-04-06";
+    version = "2.8.0";
     src = fetchFromGitHub {
       owner = "fredrikaverpil";
       repo = "neotest-golang";
-      rev = "48634bebbfa1fe63ed50f170916112c538d8e70d";
+      tag = "v2.8.0";
       hash = "sha256-dsiBQi1zKMEwxAX+rcmNszHdKOVVvCeoSW/uMKQVhjE=";
     };
     meta.homepage = "https://github.com/fredrikaverpil/neotest-golang/";
@@ -10405,12 +10405,12 @@ final: prev: {
 
   neotest-java = buildVimPlugin {
     pname = "neotest-java";
-    version = "0.36.3-unstable-2026-04-14";
+    version = "0.37.0";
     src = fetchFromGitHub {
       owner = "rcasia";
       repo = "neotest-java";
-      rev = "09e4e3db567d9d9b7772a111014b660d49feda5e";
-      hash = "sha256-PXLKB5c6NUMdAXwZ7ITwkwzIJW0nh4w5kit4j4GlZgo=";
+      tag = "v0.37.0";
+      hash = "sha256-PuXYAKkg+KM9dkSk/br7GDjXzmgqhteJepjbt9ZJGO8=";
     };
     meta.homepage = "https://github.com/rcasia/neotest-java/";
     meta.hydraPlatforms = [ ];
@@ -10587,11 +10587,11 @@ final: prev: {
 
   neotest-zig = buildVimPlugin {
     pname = "neotest-zig";
-    version = "1.4.0-unstable-2025-03-16";
+    version = "1.4.0";
     src = fetchFromGitHub {
       owner = "lawrence-laz";
       repo = "neotest-zig";
-      rev = "de63f3b9a182d374d2e71cf44385326682ec90e7";
+      tag = "1.4.0";
       hash = "sha256-nW1jkx3kZU5qOqAByaGH45Scku/TYtT1I5UoZ36/WC4=";
     };
     meta.homepage = "https://github.com/lawrence-laz/neotest-zig/";
@@ -10639,12 +10639,12 @@ final: prev: {
 
   neovim-tips = buildVimPlugin {
     pname = "neovim-tips";
-    version = "0.8.3-unstable-2026-04-09";
+    version = "0.8.4";
     src = fetchFromGitHub {
       owner = "saxon1964";
       repo = "neovim-tips";
-      rev = "da747d41c6661c8977120a0147bfe5b90b0df7c2";
-      hash = "sha256-qnG5v1KKj7SueAFpiUEGflNkBfo3gPF5fDCVmRAb51Y=";
+      tag = "v0.8.4";
+      hash = "sha256-IndNFcMe5iND8XLXv4l+BGA3QXS9SDao6Z8MwwE+qI4=";
     };
     meta.homepage = "https://github.com/saxon1964/neovim-tips/";
     meta.hydraPlatforms = [ ];
@@ -10652,11 +10652,11 @@ final: prev: {
 
   neovim-trunk = buildVimPlugin {
     pname = "neovim-trunk";
-    version = "0.1.4-unstable-2025-07-23";
+    version = "0.1.4";
     src = fetchFromGitHub {
       owner = "trunk-io";
       repo = "neovim-trunk";
-      rev = "a4521772dd7761f9a504b0e28ef6683bc81c8f53";
+      tag = "v0.1.4";
       hash = "sha256-6jpKFiSIgr5Y+RnehHpf+lEDqugdjvidw25DozRt024=";
     };
     meta.homepage = "https://github.com/trunk-io/neovim-trunk/";
@@ -10872,7 +10872,7 @@ final: prev: {
 
   nim-vim = buildVimPlugin {
     pname = "nim.vim";
-    version = "1.1-unstable-2021-11-11";
+    version = "1.1@2-unstable-2021-11-11";
     src = fetchFromGitHub {
       owner = "zah";
       repo = "nim.vim";
@@ -10937,12 +10937,12 @@ final: prev: {
 
   no-neck-pain-nvim = buildVimPlugin {
     pname = "no-neck-pain.nvim";
-    version = "2.5.3-unstable-2026-01-12";
+    version = "2.5.3";
     src = fetchFromGitHub {
       owner = "shortcuts";
       repo = "no-neck-pain.nvim";
-      rev = "4bc52782524fd50c5658685d584df6fa48fe49f9";
-      hash = "sha256-nyWYMl6W9ToAMtMJRiudH1FjsuI+5WPg27RO25gMX6s=";
+      tag = "v2.5.3";
+      hash = "sha256-KNLeeaNxywouey0myeVhqRdMVxxouX/IRGOilYtWQAA=";
     };
     meta.homepage = "https://github.com/shortcuts/no-neck-pain.nvim/";
     meta.hydraPlatforms = [ ];
@@ -10976,12 +10976,12 @@ final: prev: {
 
   none-ls-nvim = buildVimPlugin {
     pname = "none-ls.nvim";
-    version = "0-unstable-2026-04-11";
+    version = "0-unstable-2026-04-19";
     src = fetchFromGitHub {
       owner = "nvimtools";
       repo = "none-ls.nvim";
-      rev = "899e93f9f10251d7220b188eba1b837c0ba27927";
-      hash = "sha256-43aW6ajA73oV3Dpm6QENHEwP0G4oitY14VaKpGiGK1w=";
+      rev = "e135361b9c11755ef6c48f54a2c970c509b56239";
+      hash = "sha256-W4mPpNxLjCBIrjthHi/y8EJ5C/N97Hgf1P+7c19wSWA=";
     };
     meta.homepage = "https://github.com/nvimtools/none-ls.nvim/";
     meta.hydraPlatforms = [ ];
@@ -11301,11 +11301,11 @@ final: prev: {
 
   nvim-config-local = buildVimPlugin {
     pname = "nvim-config-local";
-    version = "3.0.0-unstable-2025-01-21";
+    version = "3.0.0";
     src = fetchFromGitHub {
       owner = "klen";
       repo = "nvim-config-local";
-      rev = "990f3e35e0fba8fb83012d7e85f9a6a77de7f87f";
+      tag = "3.0.0";
       hash = "sha256-07D1qzMevOzzfN2whZL5DSgrKqOJrnPjZ+9QzpwQ7Cg=";
     };
     meta.homepage = "https://github.com/klen/nvim-config-local/";
@@ -11365,11 +11365,11 @@ final: prev: {
 
   nvim-dap-docker = buildVimPlugin {
     pname = "nvim-dap-docker";
-    version = "0.2.0-unstable-2026-04-15";
+    version = "0.2.0";
     src = fetchFromGitHub {
       owner = "docker";
       repo = "nvim-dap-docker";
-      rev = "a7a6d22b786bff09c382d721d2d065fdd64a58ee";
+      tag = "v0.2.0";
       hash = "sha256-5uHdDTVdfdJk6WLM6gvVDgEndFkP9SmqrqhHzaalH/k=";
     };
     meta.homepage = "https://github.com/docker/nvim-dap-docker/";
@@ -11468,12 +11468,12 @@ final: prev: {
 
   nvim-dap-view = buildVimPlugin {
     pname = "nvim-dap-view";
-    version = "1.1.1-unstable-2026-04-13";
+    version = "1.1.1";
     src = fetchFromGitHub {
       owner = "igorlfs";
       repo = "nvim-dap-view";
-      rev = "1dd4ba2307245ca9517a4b9d99f3bf80830e4397";
-      hash = "sha256-CUH5x3Fn1PFHTMp39m4sU9jRG+t9zA0nWFfcfJ6tYF8=";
+      tag = "v1.1.1";
+      hash = "sha256-YMAP9csr7SHN2h5yPJ/nx1lezX9DaE0nLjVnr6c7xyw=";
     };
     meta.homepage = "https://github.com/igorlfs/nvim-dap-view/";
     meta.hydraPlatforms = [ ];
@@ -11663,11 +11663,11 @@ final: prev: {
 
   nvim-impairative = buildVimPlugin {
     pname = "nvim-impairative";
-    version = "0.6.0-unstable-2025-11-30";
+    version = "0.6.0";
     src = fetchFromGitHub {
       owner = "idanarye";
       repo = "nvim-impairative";
-      rev = "71825e2e0ba38b9740b7f6fcaf65c607377aaa3c";
+      tag = "v0.6.0";
       hash = "sha256-xl33sp/+wjH8Y8Uoa7j7kaQIgcMXUWYlGfCDKkZQNLk=";
     };
     meta.homepage = "https://github.com/idanarye/nvim-impairative/";
@@ -11676,12 +11676,12 @@ final: prev: {
 
   nvim-java = buildVimPlugin {
     pname = "nvim-java";
-    version = "4.1.0-unstable-2026-02-05";
+    version = "4.1.0";
     src = fetchFromGitHub {
       owner = "nvim-java";
       repo = "nvim-java";
-      rev = "602a5f7fa92f9c1d425a2159133ff9de86842f0a";
-      hash = "sha256-XdkKm3gE2S2yF8AgZPWO97BE/4yZt0M7pWdTjNKpeM4=";
+      tag = "v4.1.0";
+      hash = "sha256-w4BCKMbbFps6YxV3gyo5KGzBRJnU6h1vrUbYRq9cO0A=";
     };
     meta.homepage = "https://github.com/nvim-java/nvim-java/";
     meta.hydraPlatforms = [ ];
@@ -11689,11 +11689,11 @@ final: prev: {
 
   nvim-java-core = buildVimPlugin {
     pname = "nvim-java-core";
-    version = "2.0.0-unstable-2025-08-06";
+    version = "2.0.0";
     src = fetchFromGitHub {
       owner = "nvim-java";
       repo = "nvim-java-core";
-      rev = "229ebcdfa33c75cf746f97c46c2893b2de3626e5";
+      tag = "v2.0.0";
       hash = "sha256-cM1+Z89x2IP9CJ5Ow1kQTsp66Ay6JfVE2LcjpAbls/w=";
     };
     meta.homepage = "https://github.com/nvim-java/nvim-java-core/";
@@ -11715,11 +11715,11 @@ final: prev: {
 
   nvim-java-refactor = buildVimPlugin {
     pname = "nvim-java-refactor";
-    version = "1.8.0-unstable-2025-01-26";
+    version = "1.8.0";
     src = fetchFromGitHub {
       owner = "nvim-java";
       repo = "nvim-java-refactor";
-      rev = "b51a57d862338999059e1d1717df3bc80a3a15c0";
+      tag = "v1.8.0";
       hash = "sha256-2jYUDoPX4FvshhzkGcBRYCtiJ6O5vldnZoSR85F7U5E=";
     };
     meta.homepage = "https://github.com/nvim-java/nvim-java-refactor/";
@@ -11728,11 +11728,11 @@ final: prev: {
 
   nvim-java-test = buildVimPlugin {
     pname = "nvim-java-test";
-    version = "1.0.1-unstable-2024-07-19";
+    version = "1.0.1";
     src = fetchFromGitHub {
       owner = "nvim-java";
       repo = "nvim-java-test";
-      rev = "7f0f40e9c5b7eab5096d8bec6ac04251c6e81468";
+      tag = "v1.0.1";
       hash = "sha256-aqFg+m8EMNpQkj5aQPZaW18dtez+AsxARiEiU3ycW6I=";
     };
     meta.homepage = "https://github.com/nvim-java/nvim-java-test/";
@@ -11753,11 +11753,11 @@ final: prev: {
 
   nvim-jqx = buildVimPlugin {
     pname = "nvim-jqx";
-    version = "0.1.4-unstable-2024-05-31";
+    version = "0.1.4";
     src = fetchFromGitHub {
       owner = "gennaro-tedesco";
       repo = "nvim-jqx";
-      rev = "07393e80fa8097e82f9038fec05e948fe8a60fd1";
+      tag = "v0.1.4";
       hash = "sha256-2A1O7xSlsmG1LjwfqQxta9pdKlEu7Uj+yAVaVZolX2g=";
     };
     meta.homepage = "https://github.com/gennaro-tedesco/nvim-jqx/";
@@ -11856,7 +11856,7 @@ final: prev: {
 
   nvim-lint = buildVimPlugin {
     pname = "nvim-lint";
-    version = "0-unstable-2026-04-09";
+    version = "05-unstable-2026-04-09";
     src = fetchgit {
       url = "https://codeberg.org/mfussenegger/nvim-lint/";
       rev = "eab58b48eb11d7745c11c505e0f3057165902461";
@@ -11907,12 +11907,12 @@ final: prev: {
 
   nvim-lspconfig = buildVimPlugin {
     pname = "nvim-lspconfig";
-    version = "2.8.0-unstable-2026-04-15";
+    version = "2.8.0";
     src = fetchFromGitHub {
       owner = "neovim";
       repo = "nvim-lspconfig";
-      rev = "d10ce09e42bb0ca8600fd610c3bb58676e61208d";
-      hash = "sha256-mRMjZ10LeU9SveHiUazKAXw4pdSrOxz083DeRVht83g=";
+      tag = "v2.8.0";
+      hash = "sha256-boQBpuqeGLQV0Vnx+9zecxPEHRVnJMAWVmSld6msS7E=";
     };
     meta.homepage = "https://github.com/neovim/nvim-lspconfig/";
     meta.hydraPlatforms = [ ];
@@ -11959,12 +11959,12 @@ final: prev: {
 
   nvim-luapad = buildVimPlugin {
     pname = "nvim-luapad";
-    version = "0.3.2-unstable-2026-03-23";
+    version = "0.3.2";
     src = fetchFromGitHub {
       owner = "rafcamlet";
       repo = "nvim-luapad";
-      rev = "918c60ae919d96df1dc201cbf69eb09090148cdd";
-      hash = "sha256-FLeBdX/7cp+cp+W2ouYcG52mE16GBeVT8FNgrFSa4u8=";
+      tag = "v0.3.2";
+      hash = "sha256-zSFPXAvMuq5pL8vx1wAhHZ8h/agcwoUjioH6RIMy/AE=";
     };
     meta.homepage = "https://github.com/rafcamlet/nvim-luapad/";
     meta.hydraPlatforms = [ ];
@@ -12128,11 +12128,11 @@ final: prev: {
 
   nvim-paredit = buildVimPlugin {
     pname = "nvim-paredit";
-    version = "1.2.0-unstable-2025-08-22";
+    version = "1.2.0";
     src = fetchFromGitHub {
       owner = "julienvincent";
       repo = "nvim-paredit";
-      rev = "b6ba636874a3115d944e35746444724240568aca";
+      tag = "v1.2.0";
       hash = "sha256-nRaS6ViO+fqg6cZiyNZhCrIpFC6Lnn5Rv2WjQTmR2uA=";
     };
     meta.homepage = "https://github.com/julienvincent/nvim-paredit/";
@@ -12154,12 +12154,12 @@ final: prev: {
 
   nvim-peekup = buildVimPlugin {
     pname = "nvim-peekup";
-    version = "0.1.1-unstable-2023-02-23";
+    version = "0.1.1";
     src = fetchFromGitHub {
       owner = "gennaro-tedesco";
       repo = "nvim-peekup";
-      rev = "82251c54cd60f8504dfd9acd853eae57fe832447";
-      hash = "sha256-owZ9Emnh7imH8usPelRXXgEtFY69CxNkUIKM5coBPX4=";
+      tag = "v0.1.1";
+      hash = "sha256-Xl+aLUkAtCMQE/3j7c8jtsdKdl72H0YoEzBZptkbG88=";
     };
     meta.homepage = "https://github.com/gennaro-tedesco/nvim-peekup/";
     meta.hydraPlatforms = [ ];
@@ -12310,12 +12310,12 @@ final: prev: {
 
   nvim-snippy = buildVimPlugin {
     pname = "nvim-snippy";
-    version = "2.0.0-unstable-2026-04-09";
+    version = "2.0.0";
     src = fetchFromGitHub {
       owner = "dcampos";
       repo = "nvim-snippy";
-      rev = "f8b34f206a14eb00b5723dbc15e9a5911f1210ab";
-      hash = "sha256-lUavLo7TzpULg/MdkHlFJDt1NAZWH0/Sx8W1rgS5NsM=";
+      tag = "v2.0.0";
+      hash = "sha256-W0M1YWlQNUmeLxCOvNghY5txLNqNlp01IuSl+fkeA+I=";
     };
     meta.homepage = "https://github.com/dcampos/nvim-snippy/";
     meta.hydraPlatforms = [ ];
@@ -12401,11 +12401,11 @@ final: prev: {
 
   nvim-test = buildVimPlugin {
     pname = "nvim-test";
-    version = "1.4.1-unstable-2023-05-02";
+    version = "1.4.1";
     src = fetchFromGitHub {
       owner = "klen";
       repo = "nvim-test";
-      rev = "e06f3d029ee161f3ead6193cf27354d1eb8723c3";
+      tag = "1.4.1";
       hash = "sha256-mMi07UbMWmC75DFfW1b+sR2uRPxizibFwS2qcN9rpLI=";
     };
     meta.homepage = "https://github.com/klen/nvim-test/";
@@ -12427,12 +12427,12 @@ final: prev: {
 
   nvim-tree-lua = buildVimPlugin {
     pname = "nvim-tree.lua";
-    version = "1.17.0-unstable-2026-04-07";
+    version = "1.17.0-unstable-2026-04-16";
     src = fetchFromGitHub {
       owner = "nvim-tree";
       repo = "nvim-tree.lua";
-      rev = "509962f21ab7289d8dcd28568af539be39a8c01e";
-      hash = "sha256-EI2oVvj4YmwNf3jjLG8u0bRdj3v4L7ko1noufbf1RyA=";
+      rev = "d277467fc0d1d0e2bca88165a1de6b526f9f6fe8";
+      hash = "sha256-SRDO1680yNSSOYCLSp+TLiwim8NzFGNFyWY6yaaQVZU=";
     };
     meta.homepage = "https://github.com/nvim-tree/nvim-tree.lua/";
     meta.hydraPlatforms = [ ];
@@ -12700,11 +12700,11 @@ final: prev: {
 
   nvim-window-picker = buildVimPlugin {
     pname = "nvim-window-picker";
-    version = "2.4.0-unstable-2025-02-26";
+    version = "2.4.0";
     src = fetchFromGitHub {
       owner = "s1n7ax";
       repo = "nvim-window-picker";
-      rev = "6382540b2ae5de6c793d4aa2e3fe6dbb518505ec";
+      tag = "v2.4.0";
       hash = "sha256-ZavIPpQXLSRpJXJVJZp3N6QWHoTKRvVrFAw7jekNmX4=";
     };
     meta.homepage = "https://github.com/s1n7ax/nvim-window-picker/";
@@ -12817,12 +12817,12 @@ final: prev: {
 
   obsidian-nvim = buildVimPlugin {
     pname = "obsidian.nvim";
-    version = "3.16.2-unstable-2026-04-14";
+    version = "3.16.2-unstable-2026-04-18";
     src = fetchFromGitHub {
       owner = "obsidian-nvim";
       repo = "obsidian.nvim";
-      rev = "6e558fcdc869efcdd018d58b0a2667ed16b13d27";
-      hash = "sha256-18SV5pJDduUCqNN4k7OJTlWN4l9AB3MhhNI3IW4guIc=";
+      rev = "d6c0e5bc30937df0657c9953d135d0ebb3af7e00";
+      hash = "sha256-ZFFtVH/NswfManJ+o5x3oLhy/foQzmVj29O7UEBVkMs=";
     };
     meta.homepage = "https://github.com/obsidian-nvim/obsidian.nvim/";
     meta.hydraPlatforms = [ ];
@@ -12869,12 +12869,12 @@ final: prev: {
 
   octo-nvim = buildVimPlugin {
     pname = "octo.nvim";
-    version = "0-unstable-2026-04-12";
+    version = "0-unstable-2026-04-16";
     src = fetchFromGitHub {
       owner = "pwntester";
       repo = "octo.nvim";
-      rev = "351b2922642c3ade27c1d13374c685d1d6ab27a9";
-      hash = "sha256-eEgJ42u4TGzON3vi+MqDfN6q64Pm0osXnTIfvWvtpJY=";
+      rev = "65550fa020775fb18e6eacab86b80145560bfd9c";
+      hash = "sha256-VUm7BQ5g4VyKWAZTOhxt19JAea+DLrMltt01jbO6LUg=";
     };
     meta.homepage = "https://github.com/pwntester/octo.nvim/";
     meta.hydraPlatforms = [ ];
@@ -12921,12 +12921,12 @@ final: prev: {
 
   oklch-color-picker-nvim = buildVimPlugin {
     pname = "oklch-color-picker.nvim";
-    version = "4.1.1-unstable-2026-04-14";
+    version = "4.1.1";
     src = fetchFromGitHub {
       owner = "eero-lehtinen";
       repo = "oklch-color-picker.nvim";
-      rev = "3f343962643f63d75ae3bcf65669df2930e94411";
-      hash = "sha256-stfbbpEbyuD4kSOdxUAq/4bvbg4dWcnnOBYTI2kIJqg=";
+      tag = "v4.1.1";
+      hash = "sha256-zAPPMQyG8ys4ezoMDZYZzbiHc20TZrFjAiIwsIiIQN0=";
     };
     meta.homepage = "https://github.com/eero-lehtinen/oklch-color-picker.nvim/";
     meta.hydraPlatforms = [ ];
@@ -13038,7 +13038,7 @@ final: prev: {
 
   onedarkpro-nvim = buildVimPlugin {
     pname = "onedarkpro.nvim";
-    version = "0-unstable-2026-04-11";
+    version = "2.28.0-unstable-2026-04-11";
     src = fetchFromGitHub {
       owner = "olimorris";
       repo = "onedarkpro.nvim";
@@ -13090,7 +13090,7 @@ final: prev: {
 
   open-browser-vim = buildVimPlugin {
     pname = "open-browser.vim";
-    version = "2.0.0-unstable-2022-10-08";
+    version = "0.1.2-unstable-2022-10-08";
     src = fetchFromGitHub {
       owner = "tyru";
       repo = "open-browser.vim";
@@ -13103,12 +13103,12 @@ final: prev: {
 
   opencode-nvim = buildVimPlugin {
     pname = "opencode.nvim";
-    version = "0.7.0-unstable-2026-04-13";
+    version = "0.7.0";
     src = fetchFromGitHub {
       owner = "nickjvandyke";
       repo = "opencode.nvim";
-      rev = "4002092d701007acbb5b8fb1a47924ea719241b0";
-      hash = "sha256-mCXSkB8yGhEiWDFGupGpLeEtf4zrdmcX8xjPc5x7IDo=";
+      tag = "v0.7.0";
+      hash = "sha256-A9uhcU1Wm4yDnaON8j6KVe7ahdKIkzW3cZwZK93RNew=";
     };
     meta.homepage = "https://github.com/nickjvandyke/opencode.nvim/";
     meta.hydraPlatforms = [ ];
@@ -13116,7 +13116,7 @@ final: prev: {
 
   openingh-nvim = buildVimPlugin {
     pname = "openingh.nvim";
-    version = "1.013-unstable-2025-05-01";
+    version = "1.0.14-unstable-2025-05-01";
     src = fetchFromGitHub {
       owner = "Almo7aya";
       repo = "openingh.nvim";
@@ -13181,11 +13181,11 @@ final: prev: {
 
   otter-nvim = buildVimPlugin {
     pname = "otter.nvim";
-    version = "2.14.5-unstable-2026-03-27";
+    version = "2.14.5";
     src = fetchFromGitHub {
       owner = "jmbuhr";
       repo = "otter.nvim";
-      rev = "a455e68a99d395889ab30a25ac3846a135e93c46";
+      tag = "v2.14.5";
       hash = "sha256-kTDFzud+Kx3YAI36QhEi+WjVkB6Owao7PdUBX3mLXKw=";
     };
     meta.homepage = "https://github.com/jmbuhr/otter.nvim/";
@@ -13234,12 +13234,12 @@ final: prev: {
 
   package-info-nvim = buildVimPlugin {
     pname = "package-info.nvim";
-    version = "2.0-unstable-2025-12-27";
+    version = "2.0-unstable-2026-04-16";
     src = fetchFromGitHub {
       owner = "vuki656";
       repo = "package-info.nvim";
-      rev = "52e407af634cd5d3add0dc916c517865850113a4";
-      hash = "sha256-rKBF6gHIVXjDYJ/ogCeyogFovkj2ZsC0z2tavUHUU0k=";
+      rev = "9725099fb118bab8360e560c1219bff60763b7e1";
+      hash = "sha256-KCA7E766yRnV7XMrcwwpe7m1/pgiqecKtCWVtAlfGfU=";
     };
     meta.homepage = "https://github.com/vuki656/package-info.nvim/";
     meta.hydraPlatforms = [ ];
@@ -13638,12 +13638,12 @@ final: prev: {
 
   precognition-nvim = buildVimPlugin {
     pname = "precognition.nvim";
-    version = "1.2.0-unstable-2026-01-30";
+    version = "1.2.0";
     src = fetchFromGitHub {
       owner = "tris203";
       repo = "precognition.nvim";
-      rev = "06e4bfa339ddc55a49fd1adcbb403f6e0855c43b";
-      hash = "sha256-LudDSj96li+dKgEIOExjPsaQ/Nf+fHqWbvIyG1NBanU=";
+      tag = "v1.2.0";
+      hash = "sha256-AcBZ3by3ONZBDuY2jpfDZSutwotlh+YHA7SgCJEmrzo=";
     };
     meta.homepage = "https://github.com/tris203/precognition.nvim/";
     meta.hydraPlatforms = [ ];
@@ -13703,11 +13703,11 @@ final: prev: {
 
   prev_indent = buildVimPlugin {
     pname = "prev_indent";
-    version = "0.3-unstable-2014-03-08";
+    version = "0.3";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "prev_indent";
-      rev = "79e9b1b9a6895bfd15463c45595ca599987a4b23";
+      tag = "0.3";
       hash = "sha256-Bvp8EJnOazXfCNK8emE7LKUeT3xPNyrIIUgdNh1vuA8=";
     };
     meta.homepage = "https://github.com/vim-scripts/prev_indent/";
@@ -13716,12 +13716,12 @@ final: prev: {
 
   project-nvim = buildVimPlugin {
     pname = "project.nvim";
-    version = "3.0.1-1-unstable-2026-04-15";
+    version = "3.1.0-1";
     src = fetchFromGitHub {
       owner = "DrKJeff16";
       repo = "project.nvim";
-      rev = "cae4d20bdb436593125cf5f7c3135e068775e748";
-      hash = "sha256-zJZArVScHzRDiuIX+WwoVf4PJKQvkpQ/vJvqyWyUWzg=";
+      tag = "v3.1.0-1";
+      hash = "sha256-i3nGUb/tULq28MmiYk3C4P+FoVFSZaaO5XWx4kuTa0I=";
     };
     meta.homepage = "https://github.com/DrKJeff16/project.nvim/";
     meta.hydraPlatforms = [ ];
@@ -13794,12 +13794,12 @@ final: prev: {
 
   python-mode = buildVimPlugin {
     pname = "python-mode";
-    version = "0.14.0-unstable-2025-11-14";
+    version = "0.14.0-unstable-2026-04-18";
     src = fetchFromGitHub {
       owner = "python-mode";
       repo = "python-mode";
-      rev = "7dd171f1340ac60dd18efe393014289072cbb814";
-      hash = "sha256-nWQHBo2S3stWq6aAey8LOdAV1q04zWJkjrEjzes80KU=";
+      rev = "96751db34f3862d133679c47d74ad3d5527d365b";
+      hash = "sha256-YKIDhYDZ+dD0YU6zf1hJoXGGCNRlw4RmzOC7I/ZF5KU=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/python-mode/python-mode/";
@@ -13873,11 +13873,11 @@ final: prev: {
 
   quick-scope = buildVimPlugin {
     pname = "quick-scope";
-    version = "2.7.1-unstable-2025-06-26";
+    version = "2.7.1";
     src = fetchFromGitHub {
       owner = "unblevable";
       repo = "quick-scope";
-      rev = "6cee1d9e0b9ac0fbffeb538d4a5ba9f5628fabbc";
+      tag = "v2.7.1";
       hash = "sha256-fOS+ia+sZAK5Ctzp0E7dgLSAVgcSZPLtXDsfZrmPaLA=";
     };
     meta.homepage = "https://github.com/unblevable/quick-scope/";
@@ -13951,11 +13951,11 @@ final: prev: {
 
   rainbow-delimiters-nvim = buildVimPlugin {
     pname = "rainbow-delimiters.nvim";
-    version = "0.12.0-unstable-2026-04-06";
+    version = "0.12.0";
     src = fetchgit {
       url = "https://gitlab.com/HiPhish/rainbow-delimiters.nvim";
-      rev = "aab6caaffd79b8def22ec4320a5344f7c42f58d2";
-      hash = "sha256-aQM0Ay5GZZwcTnZ2PV4iucyBmoik98EAeIPIIJSxuYk=";
+      tag = "v0.12.0";
+      hash = "sha256-mXuANXeUUltbaE7kPi1PeREUXR+I3EdPzLgPw3gfyX8=";
     };
     meta.homepage = "https://gitlab.com/HiPhish/rainbow-delimiters.nvim";
     meta.hydraPlatforms = [ ];
@@ -14041,7 +14041,7 @@ final: prev: {
 
   rcshell-vim = buildVimPlugin {
     pname = "rcshell.vim";
-    version = "20091226-unstable-2014-12-29";
+    version = "0.2.0-unstable-2014-12-29";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "rcshell.vim";
@@ -14106,11 +14106,11 @@ final: prev: {
 
   remember-nvim = buildVimPlugin {
     pname = "remember.nvim";
-    version = "1.5.1-unstable-2026-01-13";
+    version = "1.5.1";
     src = fetchFromGitHub {
       owner = "vladdoster";
       repo = "remember.nvim";
-      rev = "85aff6dc0a5adab088ef6b9210585ded31c32c7b";
+      tag = "v1.5.1";
       hash = "sha256-kJABTjY6p+wFlNZ9VLmK5LvusHcbD/0aaZP6yOpR1Zc=";
     };
     meta.homepage = "https://github.com/vladdoster/remember.nvim/";
@@ -14119,11 +14119,11 @@ final: prev: {
 
   remote-nvim-nvim = buildVimPlugin {
     pname = "remote-nvim.nvim";
-    version = "0.3.12-unstable-2025-08-22";
+    version = "0.3.12";
     src = fetchFromGitHub {
       owner = "amitds1997";
       repo = "remote-nvim.nvim";
-      rev = "9992c2fb8bf4f11aca2c8be8db286b506f92efcb";
+      tag = "v0.3.12";
       hash = "sha256-weTaxA5M8dpx4sIKKYqHkTy0/ZoINjZ/VqAbs2FYfus=";
     };
     meta.homepage = "https://github.com/amitds1997/remote-nvim.nvim/";
@@ -14145,11 +14145,11 @@ final: prev: {
 
   renamer-nvim = buildVimPlugin {
     pname = "renamer.nvim";
-    version = "5.1.0-unstable-2022-08-29";
+    version = "5.1.0";
     src = fetchFromGitHub {
       owner = "filipdutescu";
       repo = "renamer.nvim";
-      rev = "1614d466df53899f11dd5395eaac3c09a275c384";
+      tag = "v5.1.0";
       hash = "sha256-Nz36OESAcLqaNs4kDOIdrdAFvfiUPzUP8scvJpcPAa4=";
     };
     meta.homepage = "https://github.com/filipdutescu/renamer.nvim/";
@@ -14289,12 +14289,12 @@ final: prev: {
 
   roslyn-nvim = buildVimPlugin {
     pname = "roslyn.nvim";
-    version = "0-unstable-2026-04-06";
+    version = "0-unstable-2026-04-16";
     src = fetchFromGitHub {
       owner = "seblyng";
       repo = "roslyn.nvim";
-      rev = "f2ec6ee6384c3b611ddc817b9e78b20cd0334bbb";
-      hash = "sha256-0Wpic372trtMO7FUJtcHTcaG4fEGhY7WS6P0+eeosiA=";
+      rev = "6a5e60a7c25d9ce0835aa9c69379f1c92e0a9d56";
+      hash = "sha256-Zoi5RxWJY96C4D3k9iwU2XJb8LKUFCdq5SDHWrfa5vw=";
     };
     meta.homepage = "https://github.com/seblyng/roslyn.nvim/";
     meta.hydraPlatforms = [ ];
@@ -14601,12 +14601,12 @@ final: prev: {
 
   seoul256-vim = buildVimPlugin {
     pname = "seoul256.vim";
-    version = "0-unstable-2025-07-02";
+    version = "0-unstable-2026-04-17";
     src = fetchFromGitHub {
       owner = "junegunn";
       repo = "seoul256.vim";
-      rev = "d9a91d8d4e153274e1ecc0ceb05c37f0d0de84d7";
-      hash = "sha256-bT4KvY4ezaaJyRDAJ4v3cv2twgw/Npb0rSKwsUKPCjk=";
+      rev = "d8499250154f0b26a398cd76769861afd8fb68fd";
+      hash = "sha256-dPwFpT8O91uxnxJ9drKvou+quM4iFqFW9EyeAFdWNoU=";
     };
     meta.homepage = "https://github.com/junegunn/seoul256.vim/";
     meta.hydraPlatforms = [ ];
@@ -14710,8 +14710,8 @@ final: prev: {
     src = fetchFromGitHub {
       owner = "danielfalk";
       repo = "smart-open.nvim";
-      rev = "7763800068bef69334870c10cb595d49ce27580a";
-      hash = "sha256-n4v+gbiTOW2r+4zLRGhCY5fmEznW8YEPcEJOniKH6og=";
+      rev = "1082c18eabd0fb6fcdac4a828b698ccd6e25f291";
+      hash = "sha256-Twsq8R2/Q3ffHTE3KTyyR8tln2ksEulo+Q9xY26mYEg=";
     };
     meta.homepage = "https://github.com/danielfalk/smart-open.nvim/";
     meta.hydraPlatforms = [ ];
@@ -14719,12 +14719,12 @@ final: prev: {
 
   smart-splits-nvim = buildVimPlugin {
     pname = "smart-splits.nvim";
-    version = "2.1.0-unstable-2026-04-14";
+    version = "2.1.0-unstable-2026-04-17";
     src = fetchFromGitHub {
       owner = "mrjones2014";
       repo = "smart-splits.nvim";
-      rev = "ba2850ff3d3b09785a7105c69d06a12117d4b97d";
-      hash = "sha256-IuJNQT0bN68K5lnw0ixyU/heG8V1+zUwlvm0mNvvHOw=";
+      rev = "78b9d3bd21fe479690ae5e08a1bf3602698466d8";
+      hash = "sha256-J7uzQQQhKa6NyRPJ74D35RAy5Uju2swkZZda7m2GsAU=";
     };
     meta.homepage = "https://github.com/mrjones2014/smart-splits.nvim/";
     meta.hydraPlatforms = [ ];
@@ -14900,12 +14900,12 @@ final: prev: {
 
   sort-nvim = buildVimPlugin {
     pname = "sort.nvim";
-    version = "2.4.0-unstable-2026-01-28";
+    version = "2.4.1";
     src = fetchFromGitHub {
       owner = "sQVe";
       repo = "sort.nvim";
-      rev = "3365768ad75fb7aa2a74ebaf609b7c802354fd46";
-      hash = "sha256-h6m2Zh2u5r9EMRo4CbGCXqC1bG4bUfuCYWZo4T3MEtQ=";
+      tag = "v2.4.1";
+      hash = "sha256-ZCMevcK3lqz8pXsozd4p0bbv1DpASBOtQD0ikDTRZtc=";
     };
     meta.homepage = "https://github.com/sQVe/sort.nvim/";
     meta.hydraPlatforms = [ ];
@@ -15070,12 +15070,12 @@ final: prev: {
 
   srcery-vim = buildVimPlugin {
     pname = "srcery-vim";
-    version = "2.1.0-unstable-2026-01-22";
+    version = "2.1.0-unstable-2026-04-18";
     src = fetchFromGitHub {
       owner = "srcery-colors";
       repo = "srcery-vim";
-      rev = "1fef59020077b4ed1006b4d12975dfd8ef4ee2bc";
-      hash = "sha256-oT9YQiJm8KV7roxA534JIoU15FWWd2R59rF+M/AtecQ=";
+      rev = "ca521d76f968713dabfe29b7f13d57fc257da43e";
+      hash = "sha256-3Flf84WAZkzvWNPXKfB/Fruk0EWQrf8JrZGBo4Fqbig=";
     };
     meta.homepage = "https://github.com/srcery-colors/srcery-vim/";
     meta.hydraPlatforms = [ ];
@@ -15083,12 +15083,12 @@ final: prev: {
 
   sslsecure-vim = buildVimPlugin {
     pname = "sslsecure.vim";
-    version = "1.1.1-unstable-2017-07-27";
+    version = "1.1.1";
     src = fetchFromGitHub {
       owner = "chr4";
       repo = "sslsecure.vim";
-      rev = "a1ddb42bf7ebbe9db48109bb89433492754833cf";
-      hash = "sha256-ZHo0lkG0GrmjvCZnu9z/QxREBc9dihjzjJybDK+7WfI=";
+      tag = "v1.1.1";
+      hash = "sha256-6I8AFo6Oj7h1RYBlY6Iu8oLPLt3qPf5tTbsgUnCwIa4=";
     };
     meta.homepage = "https://github.com/chr4/sslsecure.vim/";
     meta.hydraPlatforms = [ ];
@@ -15330,11 +15330,11 @@ final: prev: {
 
   swayconfig-vim = buildVimPlugin {
     pname = "swayconfig.vim";
-    version = "0.13.0-unstable-2023-08-26";
+    version = "0.13.0";
     src = fetchFromGitHub {
       owner = "jamespeapen";
       repo = "swayconfig.vim";
-      rev = "29a5e74bdd4d2958818e15b2926e408c6cd85c75";
+      tag = "0.13.0";
       hash = "sha256-/ghp3uLfQbv7sNnSeRk6wkV3XRR/ZsGm+xd8inrOG78=";
     };
     meta.homepage = "https://github.com/jamespeapen/swayconfig.vim/";
@@ -15370,11 +15370,11 @@ final: prev: {
 
   switcher-nvim = buildVimPlugin {
     pname = "switcher-nvim";
-    version = "1.1.4-unstable-2026-02-24";
+    version = "1.1.4";
     src = fetchFromGitHub {
       owner = "neovim-idea";
       repo = "switcher-nvim";
-      rev = "e476066d66781dbf58a5ee989fd5b48a4f611570";
+      tag = "v1.1.4";
       hash = "sha256-lZvtGgp4Pzl5VWfTqjpvAHXSQ8i781GMupolDpUR3l0=";
     };
     meta.homepage = "https://github.com/neovim-idea/switcher-nvim/";
@@ -15422,11 +15422,11 @@ final: prev: {
 
   tabby-nvim = buildVimPlugin {
     pname = "tabby.nvim";
-    version = "2.8.1-unstable-2026-01-07";
+    version = "2.8.1";
     src = fetchFromGitHub {
       owner = "nanozuki";
       repo = "tabby.nvim";
-      rev = "3c130e1fcb598ce39a9c292847e32d7c3987cf11";
+      tag = "v2.8.1";
       hash = "sha256-YAnw/FpSLqKjvnug4bdvbGHpYWwtDKuh/DmxhK+PSu0=";
     };
     meta.homepage = "https://github.com/nanozuki/tabby.nvim/";
@@ -15527,12 +15527,12 @@ final: prev: {
 
   tagalong-vim = buildVimPlugin {
     pname = "tagalong.vim";
-    version = "0.2.2-unstable-2023-09-07";
+    version = "0.2.2-unstable-2026-04-17";
     src = fetchFromGitHub {
       owner = "AndrewRadev";
       repo = "tagalong.vim";
-      rev = "5a2bbf2b1d5b657685a49d48d98a4aa921c1fde3";
-      hash = "sha256-zTdq7hg+tPTy803o+f3gIzb7TCw4KRgKAaLf7bBC1A4=";
+      rev = "4710bd92f3fa7fedb60b28d01de1e69200e33a7a";
+      hash = "sha256-FiIJL6L3rYmCbvlNQnKnry0443mDzgTI9RxHjR5o2d0=";
     };
     meta.homepage = "https://github.com/AndrewRadev/tagalong.vim/";
     meta.hydraPlatforms = [ ];
@@ -15815,11 +15815,11 @@ final: prev: {
 
   telescope-github-nvim = buildVimPlugin {
     pname = "telescope-github.nvim";
-    version = "1.0.2-unstable-2026-01-20";
+    version = "1.0.2";
     src = fetchFromGitHub {
       owner = "nvim-telescope";
       repo = "telescope-github.nvim";
-      rev = "cdd3ce7d317729709821d33820c619be21b22948";
+      tag = "1.0.2";
       hash = "sha256-Neojvrrjq6S+s1ZKW389N3SK4NvInkrIUVcDX8Mj7I8=";
     };
     meta.homepage = "https://github.com/nvim-telescope/telescope-github.nvim/";
@@ -16219,11 +16219,11 @@ final: prev: {
 
   themery-nvim = buildVimPlugin {
     pname = "themery.nvim";
-    version = "2.0.1-unstable-2025-01-01";
+    version = "2.0.1";
     src = fetchFromGitHub {
       owner = "zaldih";
       repo = "themery.nvim";
-      rev = "bfa58f4b279d21cb515b28023e1b68ec908584b2";
+      tag = "v2.0.1";
       hash = "sha256-1I1fr4Hq6547pyj1yUq9yoYjnc/FO0z+x0lrXkwaLXM=";
     };
     meta.homepage = "https://github.com/zaldih/themery.nvim/";
@@ -16271,11 +16271,11 @@ final: prev: {
 
   timestamp-vim = buildVimPlugin {
     pname = "timestamp.vim";
-    version = "1.21-unstable-2010-11-06";
+    version = "1.21";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "timestamp.vim";
-      rev = "0437f9bddd4e699e8e9de176daacec234d42b56c";
+      tag = "1.21";
       hash = "sha256-FzEMhfvgIE7tlX1LzRQ7ZuYF9aQK6yoHuqT28+vSerc=";
     };
     meta.homepage = "https://github.com/vim-scripts/timestamp.vim/";
@@ -16297,12 +16297,12 @@ final: prev: {
 
   tinted-nvim = buildVimPlugin {
     pname = "tinted-nvim";
-    version = "1.0.0-unstable-2026-04-14";
+    version = "1.0.0-unstable-2026-04-19";
     src = fetchFromGitHub {
       owner = "tinted-theming";
       repo = "tinted-nvim";
-      rev = "5ccd9794d811a5246b34122933e0c41f2de84eaf";
-      hash = "sha256-haRkM0LB0JyoEl3IHP0K8a1mTu5vgEX2UH05sWN4wjE=";
+      rev = "13502cdf2cb854b7bb25473241aeb76458523e6f";
+      hash = "sha256-OSbwHoC/5Xieqqm61h4E32NJz+zNWcQBM/qotQgXA6s=";
     };
     meta.homepage = "https://github.com/tinted-theming/tinted-nvim/";
     meta.hydraPlatforms = [ ];
@@ -16310,12 +16310,12 @@ final: prev: {
 
   tinted-vim = buildVimPlugin {
     pname = "tinted-vim";
-    version = "0-unstable-2026-04-14";
+    version = "01-unstable-2026-04-19";
     src = fetchFromGitHub {
       owner = "tinted-theming";
       repo = "tinted-vim";
-      rev = "72c2a517a2227a0a405f401bb953bada72df5003";
-      hash = "sha256-/ibMPlVaGjVGGmtvyirMJRORBEYVV3kYBbiJy3x1b4s=";
+      rev = "3b6128ba023812420defc3e870714e2131a564dd";
+      hash = "sha256-R5VMt5t2lZAwkArkdr6seQc5lL/gmYYeHe/fIfODo0s=";
     };
     meta.homepage = "https://github.com/tinted-theming/tinted-vim/";
     meta.hydraPlatforms = [ ];
@@ -16349,12 +16349,12 @@ final: prev: {
 
   tiny-glimmer-nvim = buildVimPlugin {
     pname = "tiny-glimmer.nvim";
-    version = "0-unstable-2026-01-19";
+    version = "0-unstable-2026-04-16";
     src = fetchFromGitHub {
       owner = "rachartier";
       repo = "tiny-glimmer.nvim";
-      rev = "932e6c2cc4a43ce578f007db1f8f61ad6798f938";
-      hash = "sha256-Lgdeu3xRXKf7YcuPKPnVvECzQR+RzC0bM+AiilHLLVg=";
+      rev = "1f1f26d84882b6f216cbeba548f2359c2118a876";
+      hash = "sha256-DccGp/CzBxLszWVqfZLl/NRm82FKsLQ8Z7j286PB2i8=";
     };
     meta.homepage = "https://github.com/rachartier/tiny-glimmer.nvim/";
     meta.hydraPlatforms = [ ];
@@ -16362,12 +16362,12 @@ final: prev: {
 
   tiny-inline-diagnostic-nvim = buildVimPlugin {
     pname = "tiny-inline-diagnostic.nvim";
-    version = "0-unstable-2026-04-05";
+    version = "0-unstable-2026-04-17";
     src = fetchFromGitHub {
       owner = "rachartier";
       repo = "tiny-inline-diagnostic.nvim";
-      rev = "57a0eb84b2008c76e77930639890d9874195b1e1";
-      hash = "sha256-mJl6yuTH79QsfKRktBGzPOlnL1x3/KoOAWyDGGw/AwM=";
+      rev = "b3b91e086795c036ecfe70429b72b26bcb302c91";
+      hash = "sha256-yYxwyXuOIb+Ac5f8OonwsJny00bqfL7cWDtcjsVtP5o=";
     };
     meta.homepage = "https://github.com/rachartier/tiny-inline-diagnostic.nvim/";
     meta.hydraPlatforms = [ ];
@@ -16440,11 +16440,11 @@ final: prev: {
 
   todo-comments-nvim = buildVimPlugin {
     pname = "todo-comments.nvim";
-    version = "1.5.0-unstable-2025-11-10";
+    version = "1.5.0";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "todo-comments.nvim";
-      rev = "31e3c38ce9b29781e4422fc0322eb0a21f4e8668";
+      tag = "v1.5.0";
       hash = "sha256-VGeIRfwQsHgSO89Pmn6yIP9na1F6mmYZx0HDLe9IKCQ=";
     };
     meta.homepage = "https://github.com/folke/todo-comments.nvim/";
@@ -16572,12 +16572,12 @@ final: prev: {
 
   treesj = buildVimPlugin {
     pname = "treesj";
-    version = "0-unstable-2026-03-14";
+    version = "0-unstable-2026-04-16";
     src = fetchFromGitHub {
       owner = "Wansmer";
       repo = "treesj";
-      rev = "26bc2a8432ba3ea79ed6aa346fba780a3d372570";
-      hash = "sha256-rPr0O30OwF22FNWnWQkJQ5P6fR/esSeanz4c1gPV84c=";
+      rev = "5fa4e7ba3517f8fe743bb4488f9e9c7ce83330fc";
+      hash = "sha256-qtfZ+wc5oWiuomvzD3SWUvYr6/z2wp+kZeMjKELJHog=";
     };
     meta.homepage = "https://github.com/Wansmer/treesj/";
     meta.hydraPlatforms = [ ];
@@ -16611,11 +16611,11 @@ final: prev: {
 
   trim-nvim = buildVimPlugin {
     pname = "trim.nvim";
-    version = "0.11.0-unstable-2025-12-30";
+    version = "0.11.0";
     src = fetchFromGitHub {
       owner = "cappyzawa";
       repo = "trim.nvim";
-      rev = "765360a6f6ac732f4c78c5c694f4b892a55b53ec";
+      tag = "v0.11.0";
       hash = "sha256-h4dgbcOY2ji+TeX0jlMohDe2oL5paogl7Tt6lZG9i7M=";
     };
     meta.homepage = "https://github.com/cappyzawa/trim.nvim/";
@@ -16703,11 +16703,11 @@ final: prev: {
 
   tsc-nvim = buildVimPlugin {
     pname = "tsc.nvim";
-    version = "2.10.1-unstable-2026-01-14";
+    version = "2.10.1";
     src = fetchFromGitHub {
       owner = "dmmulroy";
       repo = "tsc.nvim";
-      rev = "e083bcf1e54bc3af7df92b33235efb334e8c782c";
+      tag = "v2.10.1";
       hash = "sha256-W48Jfa750jW3mB7ObDVdZXDaZDfbbA46cgMPNkPR6jg=";
     };
     meta.homepage = "https://github.com/dmmulroy/tsc.nvim/";
@@ -16769,12 +16769,12 @@ final: prev: {
 
   tv-nvim = buildVimPlugin {
     pname = "tv.nvim";
-    version = "0-unstable-2026-03-22";
+    version = "0-unstable-2026-04-17";
     src = fetchFromGitHub {
       owner = "alexpasmantier";
       repo = "tv.nvim";
-      rev = "c0603ca8f31299c83deaa9a24a63d67116db25cd";
-      hash = "sha256-Yp9+SDNhfY416UeOguncGeztWOydgfQOpU4bOxHsMo8=";
+      rev = "b6611fa96f1b5e7a1f01d31db944b87058f03146";
+      hash = "sha256-MTMYohhexSzfV7qVY84JmeyC9JcxoX3FsU2k9NpeEMk=";
     };
     meta.homepage = "https://github.com/alexpasmantier/tv.nvim/";
     meta.hydraPlatforms = [ ];
@@ -16899,12 +16899,12 @@ final: prev: {
 
   ultisnips = buildVimPlugin {
     pname = "ultisnips";
-    version = "3.2-unstable-2026-04-06";
+    version = "3.2-unstable-2026-04-18";
     src = fetchFromGitHub {
       owner = "SirVer";
       repo = "ultisnips";
-      rev = "347567792219f089d9d3091bab49ce94f76fb10f";
-      hash = "sha256-Fo/CqDnkM3M/7rx7djDalumfZsLp5L+kI+Pz99YrHy0=";
+      rev = "724e506c6c852ea9bd60720d878a09a55eb3eb74";
+      hash = "sha256-HhTFCWpE5ljk2M4z9/XHBobLMIW6DO9mpVF5BEfY624=";
     };
     meta.homepage = "https://github.com/SirVer/ultisnips/";
     meta.hydraPlatforms = [ ];
@@ -16925,7 +16925,7 @@ final: prev: {
 
   undotree = buildVimPlugin {
     pname = "undotree";
-    version = "0-unstable-2026-03-08";
+    version = "6.1-unstable-2026-03-08";
     src = fetchFromGitHub {
       owner = "mbbill";
       repo = "undotree";
@@ -16977,12 +16977,12 @@ final: prev: {
 
   unimpaired-which-key-nvim = buildVimPlugin {
     pname = "unimpaired-which-key.nvim";
-    version = "2.0-unstable-2024-08-16";
+    version = "2.0";
     src = fetchFromGitHub {
       owner = "afreakk";
       repo = "unimpaired-which-key.nvim";
-      rev = "c35f413a631e2d2a29778cc390e4d2da28fc2727";
-      hash = "sha256-47GUUq+dD2yB4b8gAKI+pZXNugw9D4GKwLklRg7JU4c=";
+      tag = "v2.0";
+      hash = "sha256-a/2B3tbZhfCVtNwg/q2Eral6KWScGxSY9K+yWl/mIaE=";
     };
     meta.homepage = "https://github.com/afreakk/unimpaired-which-key.nvim/";
     meta.hydraPlatforms = [ ];
@@ -16990,11 +16990,11 @@ final: prev: {
 
   unison = buildVimPlugin {
     pname = "unison";
-    version = "0-unstable-2026-04-14";
+    version = "1.2.0";
     src = fetchFromGitHub {
       owner = "unisonweb";
       repo = "unison";
-      rev = "6f5937927d0fff6299052fffa22829a11ee80b8d";
+      tag = "release/1.2.0";
       hash = "sha256-ku6Bxg3jJruYOgrBRUzsankQtNryDmv1nWWjhvdskXs=";
     };
     meta.homepage = "https://github.com/unisonweb/unison/";
@@ -17003,7 +17003,7 @@ final: prev: {
 
   unite-vim = buildVimPlugin {
     pname = "unite.vim";
-    version = "0-unstable-2023-05-18";
+    version = "6.3-unstable-2023-05-18";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "unite.vim";
@@ -17042,7 +17042,7 @@ final: prev: {
 
   utl-vim = buildVimPlugin {
     pname = "utl.vim";
-    version = "2.0-unstable-2010-10-18";
+    version = "3.0a-ALPHA-unstable-2010-10-18";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "utl.vim";
@@ -17224,11 +17224,11 @@ final: prev: {
 
   vim-SyntaxRange = buildVimPlugin {
     pname = "vim-SyntaxRange";
-    version = "1.04-unstable-2024-11-13";
+    version = "1.04";
     src = fetchFromGitHub {
       owner = "inkarkat";
       repo = "vim-SyntaxRange";
-      rev = "78004d2ec1d68f9d1d8b54c1803a52feb2f938f3";
+      tag = "1.04";
       hash = "sha256-uicJ4cqoWOrc3dx6DnH/VdRFQXqVmauLyTcgyIrIwJU=";
     };
     meta.homepage = "https://github.com/inkarkat/vim-SyntaxRange/";
@@ -17497,11 +17497,11 @@ final: prev: {
 
   vim-advanced-sorters = buildVimPlugin {
     pname = "vim-advanced-sorters";
-    version = "1.31-unstable-2024-11-10";
+    version = "1.31";
     src = fetchFromGitHub {
       owner = "inkarkat";
       repo = "vim-AdvancedSorters";
-      rev = "4975c129954f29c74c4de173530248929e4ecc91";
+      tag = "1.31";
       hash = "sha256-VhGa3KrOS11I66RtoZyw+x/7yBwUsbYNJbiys/XeISI=";
     };
     meta.homepage = "https://github.com/inkarkat/vim-AdvancedSorters/";
@@ -18108,7 +18108,7 @@ final: prev: {
 
   vim-clojure-static = buildVimPlugin {
     pname = "vim-clojure-static";
-    version = "0-unstable-2017-10-23";
+    version = "011-unstable-2017-10-23";
     src = fetchFromGitHub {
       owner = "guns";
       repo = "vim-clojure-static";
@@ -18498,11 +18498,11 @@ final: prev: {
 
   vim-dim = buildVimPlugin {
     pname = "vim-dim";
-    version = "1.2.0-unstable-2025-11-20";
+    version = "1.2.0";
     src = fetchFromGitHub {
       owner = "jeffkreeftmeijer";
       repo = "vim-dim";
-      rev = "2b560e3810d56546b1ccfcc977eb9890d50fe574";
+      tag = "1.2.0";
       hash = "sha256-M5tbfC3zZTSC6xYrVBNx3GtLfWn65qhs1+DxykrkGdQ=";
     };
     meta.homepage = "https://github.com/jeffkreeftmeijer/vim-dim/";
@@ -18680,11 +18680,11 @@ final: prev: {
 
   vim-easytags = buildVimPlugin {
     pname = "vim-easytags";
-    version = "3.11-unstable-2015-07-01";
+    version = "3.11";
     src = fetchFromGitHub {
       owner = "xolox";
       repo = "vim-easytags";
-      rev = "72a8753b5d0a951e547c51b13633f680a95b5483";
+      tag = "3.11";
       hash = "sha256-UYTofWq9aLN/oys89tdOC6yn+US3g1jDAga1olxQEEU=";
     };
     meta.homepage = "https://github.com/xolox/vim-easytags/";
@@ -18836,7 +18836,7 @@ final: prev: {
 
   vim-eunuch = buildVimPlugin {
     pname = "vim-eunuch";
-    version = "0-unstable-2024-12-29";
+    version = "1.3-unstable-2024-12-29";
     src = fetchFromGitHub {
       owner = "tpope";
       repo = "vim-eunuch";
@@ -18901,11 +18901,11 @@ final: prev: {
 
   vim-fetch = buildVimPlugin {
     pname = "vim-fetch";
-    version = "3.1.0-unstable-2026-02-14";
+    version = "3.1.0";
     src = fetchFromGitHub {
       owner = "wsdjeg";
       repo = "vim-fetch";
-      rev = "b88bc5c4a8652b73bcdb577e0c90700a5064fd00";
+      tag = "v3.1.0";
       hash = "sha256-IQ1P0jqRn6qUhdRp2zoLb2Tgd57/wTKq2W43aM+lj+A=";
     };
     meta.homepage = "https://github.com/wsdjeg/vim-fetch/";
@@ -19057,11 +19057,11 @@ final: prev: {
 
   vim-ft-diff_fold = buildVimPlugin {
     pname = "vim-ft-diff_fold";
-    version = "0.2.0-unstable-2013-02-10";
+    version = "0.2.0";
     src = fetchFromGitHub {
       owner = "thinca";
       repo = "vim-ft-diff_fold";
-      rev = "89771dffd3682ef82a4b3b3e9c971b9909f08e87";
+      tag = "v0.2.0";
       hash = "sha256-qjqNarMKuNb6dsXeh/euV2jl7ApLih72o1V9NzsraS4=";
     };
     meta.homepage = "https://github.com/thinca/vim-ft-diff_fold/";
@@ -19187,7 +19187,7 @@ final: prev: {
 
   vim-git = buildVimPlugin {
     pname = "vim-git";
-    version = "0-unstable-2024-10-03";
+    version = "7.4-unstable-2024-10-03";
     src = fetchFromGitHub {
       owner = "tpope";
       repo = "vim-git";
@@ -19330,7 +19330,7 @@ final: prev: {
 
   vim-grepper = buildVimPlugin {
     pname = "vim-grepper";
-    version = "0-unstable-2025-02-18";
+    version = "1.4-unstable-2025-02-18";
     src = fetchFromGitHub {
       owner = "mhinz";
       repo = "vim-grepper";
@@ -19356,11 +19356,11 @@ final: prev: {
 
   vim-gui-position = buildVimPlugin {
     pname = "vim-gui-position";
-    version = "1.0.1-unstable-2019-06-06";
+    version = "1.0.1";
     src = fetchFromGitHub {
       owner = "brennanfee";
       repo = "vim-gui-position";
-      rev = "065d0dcf96c28cfc0003d72c1b3c49203632f62a";
+      tag = "v1.0.1";
       hash = "sha256-w5LcBaqotGkgQy/f/cs4dkQnLIPQ0fOoXl4n5edMe4Y=";
     };
     meta.homepage = "https://github.com/brennanfee/vim-gui-position/";
@@ -19382,12 +19382,12 @@ final: prev: {
 
   vim-habamax = buildVimPlugin {
     pname = "vim-habamax";
-    version = "0-unstable-2026-02-08";
+    version = "0-unstable-2026-04-16";
     src = fetchFromGitHub {
       owner = "habamax";
       repo = "vim-habamax";
-      rev = "4803105d78f54bbc1fe3d7c84c8e0bff9fa042cd";
-      hash = "sha256-7BBUeYLgmmmmIrvWdNIkUgxBruGyxMz26lgLpf9KaPE=";
+      rev = "20f89dedde764c7026254359a3aa0507bb0174f3";
+      hash = "sha256-vqrYsCDKz1c0uLsaCcwpG0dS+ipVNRZknsC+3i7kICI=";
     };
     meta.homepage = "https://github.com/habamax/vim-habamax/";
     meta.hydraPlatforms = [ ];
@@ -19591,11 +19591,11 @@ final: prev: {
 
   vim-humanoid-colorscheme = buildVimPlugin {
     pname = "vim-humanoid-colorscheme";
-    version = "0.2-unstable-2024-11-03";
+    version = "0.2";
     src = fetchFromGitHub {
       owner = "humanoid-colors";
       repo = "vim-humanoid-colorscheme";
-      rev = "f1b442b2e154937e8127bf09376b1665265b9916";
+      tag = "0.2";
       hash = "sha256-h90J8q8WZDHTZr6MuN9PHzbwbPGK3Bu/ErG0uZDjyX8=";
     };
     meta.homepage = "https://github.com/humanoid-colors/vim-humanoid-colorscheme/";
@@ -19956,11 +19956,11 @@ final: prev: {
 
   vim-jsonpath = buildVimPlugin {
     pname = "vim-jsonpath";
-    version = "0.5.2-unstable-2020-06-16";
+    version = "0.5.2";
     src = fetchFromGitHub {
       owner = "mogelbrod";
       repo = "vim-jsonpath";
-      rev = "af9c07b87765fc5aee176a894bc91fb04a5e3c47";
+      tag = "v0.5.2";
       hash = "sha256-SdE8BKpZ5civFG/ET0+GeHvGc6gK6+dWP55mQrthqVA=";
     };
     meta.homepage = "https://github.com/mogelbrod/vim-jsonpath/";
@@ -20203,11 +20203,11 @@ final: prev: {
 
   vim-localvimrc = buildVimPlugin {
     pname = "vim-localvimrc";
-    version = "3.2.0-unstable-2024-10-25";
+    version = "3.2.0";
     src = fetchFromGitHub {
       owner = "embear";
       repo = "vim-localvimrc";
-      rev = "b249c5a6bf324b0d5e62ccacfffcd36c6a703d84";
+      tag = "v3.2.0";
       hash = "sha256-7lvW0w3D8cv4xre1aLqN4HTg3BgdDi4silPuV6sv+PQ=";
     };
     meta.homepage = "https://github.com/embear/vim-localvimrc/";
@@ -20255,12 +20255,12 @@ final: prev: {
 
   vim-lsp = buildVimPlugin {
     pname = "vim-lsp";
-    version = "0.1.4-unstable-2026-03-30";
+    version = "0.1.4-unstable-2026-04-18";
     src = fetchFromGitHub {
       owner = "prabirshrestha";
       repo = "vim-lsp";
-      rev = "0c49560e5fbc97876e51bef6b993e48677cc15fc";
-      hash = "sha256-JSRwIPCQW7Dq/SAJjnrBXJB2iRiKOqro8CqICDwzh5w=";
+      rev = "474c656659b5fb51eec6770309e0211c8aa49b5b";
+      hash = "sha256-ZMqeuTKyQAknqXA4IvNCzgumcrafu0sLNp3ZFwQ6kj4=";
     };
     meta.homepage = "https://github.com/prabirshrestha/vim-lsp/";
     meta.hydraPlatforms = [ ];
@@ -20346,7 +20346,7 @@ final: prev: {
 
   vim-maktaba = buildVimPlugin {
     pname = "vim-maktaba";
-    version = "1.14.0-unstable-2023-03-21";
+    version = "0.15.0-unstable-2023-03-21";
     src = fetchFromGitHub {
       owner = "google";
       repo = "vim-maktaba";
@@ -20489,11 +20489,11 @@ final: prev: {
 
   vim-misc = buildVimPlugin {
     pname = "vim-misc";
-    version = "1.17.6-unstable-2015-05-21";
+    version = "1.17.6";
     src = fetchFromGitHub {
       owner = "xolox";
       repo = "vim-misc";
-      rev = "3e6b8fb6f03f13434543ce1f5d24f6a5d3f34f0b";
+      tag = "1.17.6";
       hash = "sha256-0XGugINNYH+o8uPePNz28Nojy1dxdVD8RYU53xA6qWU=";
     };
     meta.homepage = "https://github.com/xolox/vim-misc/";
@@ -20671,11 +20671,11 @@ final: prev: {
 
   vim-niceblock = buildVimPlugin {
     pname = "vim-niceblock";
-    version = "0.2.0-unstable-2018-09-06";
+    version = "0.2.0";
     src = fetchFromGitHub {
       owner = "kana";
       repo = "vim-niceblock";
-      rev = "9302f527eefc0fde8df983cbb9710ad52c4213b5";
+      tag = "0.2.0";
       hash = "sha256-4tdDTzAaZTatKrA3UufL3a8fayxDEF18woFKEPTpGbQ=";
     };
     meta.homepage = "https://github.com/kana/vim-niceblock/";
@@ -20827,7 +20827,7 @@ final: prev: {
 
   vim-openscad = buildVimPlugin {
     pname = "vim-openscad";
-    version = "0-unstable-2022-07-26";
+    version = "0_3-unstable-2022-07-26";
     src = fetchFromGitHub {
       owner = "sirtaj";
       repo = "vim-openscad";
@@ -20840,11 +20840,11 @@ final: prev: {
 
   vim-operator-replace = buildVimPlugin {
     pname = "vim-operator-replace";
-    version = "0.0.5-unstable-2015-02-24";
+    version = "0.0.5";
     src = fetchFromGitHub {
       owner = "kana";
       repo = "vim-operator-replace";
-      rev = "1345a556a321a092716e149d4765a5e17c0e9f0f";
+      tag = "0.0.5";
       hash = "sha256-2Gyr95P5bQqy9BC2WiOU6NuXvzuHNdydvH/xH8xdkR0=";
     };
     meta.homepage = "https://github.com/kana/vim-operator-replace/";
@@ -20866,11 +20866,11 @@ final: prev: {
 
   vim-operator-user = buildVimPlugin {
     pname = "vim-operator-user";
-    version = "0.1.0-unstable-2015-02-17";
+    version = "0.1.0";
     src = fetchFromGitHub {
       owner = "kana";
       repo = "vim-operator-user";
-      rev = "c3dfd41c1ed516b4b901c97562e644de62c367aa";
+      tag = "0.1.0";
       hash = "sha256-yykX2bTr77HMqDjFt6VQLI1qNHodxYIom5s8XrN3wps=";
     };
     meta.homepage = "https://github.com/kana/vim-operator-user/";
@@ -21074,11 +21074,11 @@ final: prev: {
 
   vim-pencil = buildVimPlugin {
     pname = "vim-pencil";
-    version = "1.6.1-unstable-2023-04-03";
+    version = "1.6.1";
     src = fetchFromGitHub {
       owner = "preservim";
       repo = "vim-pencil";
-      rev = "6d70438a8886eaf933c38a7a43a61adb0a7815ed";
+      tag = "1.6.1";
       hash = "sha256-CkUROC4vyIdNbRONCgOnuPky8pZXE25KHKU9icCqWKI=";
     };
     meta.homepage = "https://github.com/preservim/vim-pencil/";
@@ -21100,11 +21100,11 @@ final: prev: {
 
   vim-phabricator = buildVimPlugin {
     pname = "vim-phabricator";
-    version = "1.2-unstable-2021-11-06";
+    version = "1.2";
     src = fetchFromGitHub {
       owner = "jparise";
       repo = "vim-phabricator";
-      rev = "898c55068a2066973eafe2b2eba09d7c8db5dd98";
+      tag = "v1.2";
       hash = "sha256-Osm/TPV8zCVKwAaJztZSOSGe1VPFrmTsz6Iq52N077c=";
     };
     meta.homepage = "https://github.com/jparise/vim-phabricator/";
@@ -21204,12 +21204,12 @@ final: prev: {
 
   vim-prettier = buildVimPlugin {
     pname = "vim-prettier";
-    version = "1.0.0-unstable-2023-10-10";
+    version = "1.0.0";
     src = fetchFromGitHub {
       owner = "prettier";
       repo = "vim-prettier";
-      rev = "7dbdbb12c50a9f4ba72390cce2846248e4368fd0";
-      hash = "sha256-5fQIXYOCdQ4KltY23PFa49H0SwJmMCvE+RxPffAFq8I=";
+      tag = "1.0.0";
+      hash = "sha256-pgSTKOUzmtzjfNeF3mKcNqqcBY44kHfC30xD5HiL9PY=";
     };
     meta.homepage = "https://github.com/prettier/vim-prettier/";
     meta.hydraPlatforms = [ ];
@@ -21295,7 +21295,7 @@ final: prev: {
 
   vim-ps1 = buildVimPlugin {
     pname = "vim-ps1";
-    version = "2.81-unstable-2024-03-06";
+    version = "2.9-unstable-2024-03-06";
     src = fetchFromGitHub {
       owner = "PProvost";
       repo = "vim-ps1";
@@ -21542,7 +21542,7 @@ final: prev: {
 
   vim-ruby = buildVimPlugin {
     pname = "vim-ruby";
-    version = "0-unstable-2025-04-28";
+    version = "20220329-unstable-2025-04-28";
     src = fetchFromGitHub {
       owner = "vim-ruby";
       repo = "vim-ruby";
@@ -21581,12 +21581,12 @@ final: prev: {
 
   vim-sayonara = buildVimPlugin {
     pname = "vim-sayonara";
-    version = "0-unstable-2021-08-12";
+    version = "0-unstable-2021-09-03";
     src = fetchFromGitHub {
       owner = "mhinz";
       repo = "vim-sayonara";
-      rev = "7e774f58c5865d9c10d40396850b35ab95af17c5";
-      hash = "sha256-QDBK6ezXuLpAYh6V1fpwbJkud+t34aPBu/uR4pf8QlQ=";
+      rev = "75c73f3cf3e96f8c09db5291970243699aadc02c";
+      hash = "sha256-R/NrlXJHdo5GrwztPGXogh9tRGA9WTRtwb96JqitDPY=";
     };
     meta.homepage = "https://github.com/mhinz/vim-sayonara/";
     meta.hydraPlatforms = [ ];
@@ -21724,7 +21724,7 @@ final: prev: {
 
   vim-signify = buildVimPlugin {
     pname = "vim-signify";
-    version = "0-unstable-2026-03-12";
+    version = "1.9-unstable-2026-03-12";
     src = fetchFromGitHub {
       owner = "mhinz";
       repo = "vim-signify";
@@ -21880,11 +21880,11 @@ final: prev: {
 
   vim-sneak = buildVimPlugin {
     pname = "vim-sneak";
-    version = "1.11.0-unstable-2025-12-05";
+    version = "1.11.0";
     src = fetchFromGitHub {
       owner = "justinmk";
       repo = "vim-sneak";
-      rev = "feea86adcfbf8e6b5e71fdd5f4f5736fd8819fdb";
+      tag = "1.11.0";
       hash = "sha256-VkCownDdBKHXaa4KCJ+c0h4SVImmkkC4bbqP0uaQyPQ=";
     };
     meta.homepage = "https://github.com/justinmk/vim-sneak/";
@@ -22010,11 +22010,11 @@ final: prev: {
 
   vim-startuptime = buildVimPlugin {
     pname = "vim-startuptime";
-    version = "4.6.0-unstable-2026-04-10";
+    version = "4.6.0";
     src = fetchFromGitHub {
       owner = "dstein64";
       repo = "vim-startuptime";
-      rev = "f10474b400c197787a0434548d842a2db583c333";
+      tag = "v4.6.0";
       hash = "sha256-rfY5lcDI4PwjLEqwmli1iG7ugZuplETmAYBNAoJX0ho=";
     };
     meta.homepage = "https://github.com/dstein64/vim-startuptime/";
@@ -22087,7 +22087,7 @@ final: prev: {
 
   vim-subversive = buildVimPlugin {
     pname = "vim-subversive";
-    version = "1.0-unstable-2024-01-02";
+    version = "0.0.0-unstable-2024-01-02";
     src = fetchFromGitHub {
       owner = "svermeulen";
       repo = "vim-subversive";
@@ -22164,11 +22164,11 @@ final: prev: {
 
   vim-tabby = buildVimPlugin {
     pname = "vim-tabby";
-    version = "2.0.2-unstable-2025-01-13";
+    version = "2.0.2";
     src = fetchFromGitHub {
       owner = "TabbyML";
       repo = "vim-tabby";
-      rev = "5e30c429354b8e0fd5bbc7634be4abac5518bb80";
+      tag = "2.0.2";
       hash = "sha256-RLPxedKayUQXsC8TSMvq4rM631WbyWkAbUdemwOPQsg=";
     };
     meta.homepage = "https://github.com/TabbyML/vim-tabby/";
@@ -22269,11 +22269,11 @@ final: prev: {
 
   vim-test = buildVimPlugin {
     pname = "vim-test";
-    version = "3.1.0-unstable-2026-04-13";
+    version = "3.1.0";
     src = fetchFromGitHub {
       owner = "vim-test";
       repo = "vim-test";
-      rev = "bc0e94059de40641d163516a83c63bc45c716acf";
+      tag = "v3.1.0";
       hash = "sha256-vPACu8GlWxFITasOyWE9E87qqXLxG5WMn8h2XKNGD0I=";
     };
     meta.homepage = "https://github.com/vim-test/vim-test/";
@@ -22295,11 +22295,11 @@ final: prev: {
 
   vim-textobj-entire = buildVimPlugin {
     pname = "vim-textobj-entire";
-    version = "0.0.4-unstable-2018-01-19";
+    version = "0.0.4";
     src = fetchFromGitHub {
       owner = "kana";
       repo = "vim-textobj-entire";
-      rev = "64a856c9dff3425ed8a863b9ec0a21dbaee6fb3a";
+      tag = "0.0.4";
       hash = "sha256-te7ljHY7lzu+fmbakTkPKxF312+Q0LozTLazxQvSYE8=";
     };
     meta.homepage = "https://github.com/kana/vim-textobj-entire/";
@@ -22308,11 +22308,11 @@ final: prev: {
 
   vim-textobj-function = buildVimPlugin {
     pname = "vim-textobj-function";
-    version = "0.4.0-unstable-2014-05-03";
+    version = "0.4.0";
     src = fetchFromGitHub {
       owner = "kana";
       repo = "vim-textobj-function";
-      rev = "adb50f38499b1f558cbd58845e3e91117e4538cf";
+      tag = "0.4.0";
       hash = "sha256-OuaNgW1dx0PW0eKS4QpdZpeBvZUOMPMuhPCnqAUIlDM=";
     };
     meta.homepage = "https://github.com/kana/vim-textobj-function/";
@@ -22503,12 +22503,12 @@ final: prev: {
 
   vim-trailing-whitespace = buildVimPlugin {
     pname = "vim-trailing-whitespace";
-    version = "1.0-unstable-2023-02-28";
+    version = "1.0-unstable-2026-04-16";
     src = fetchFromGitHub {
       owner = "bronson";
       repo = "vim-trailing-whitespace";
-      rev = "5540b3faa2288b226a8d9a4e8244558b12c598aa";
-      hash = "sha256-5HGXzRLRXX0Vquoqt1OwDlcc8wuvirVGx8B6kBHP7oU=";
+      rev = "dc22ff46010e55d2c33edd21cdcd14f99e729b6f";
+      hash = "sha256-WAfwgTbz9mgEpI0nMgZTzukdPyyiRehhbtSUClOO4bE=";
     };
     meta.homepage = "https://github.com/bronson/vim-trailing-whitespace/";
     meta.hydraPlatforms = [ ];
@@ -22763,11 +22763,11 @@ final: prev: {
 
   vim-wakatime = buildVimPlugin {
     pname = "vim-wakatime";
-    version = "12.0.0-unstable-2026-04-13";
+    version = "12.0.0";
     src = fetchFromGitHub {
       owner = "wakatime";
       repo = "vim-wakatime";
-      rev = "cb7ba055330245b3a9d29f8bb4b82aeb2d52e580";
+      tag = "12.0.0";
       hash = "sha256-3D+07D3NKndFeTSNMJiG1HJl5Cv5/GjWJUU+6FOSI/k=";
     };
     meta.homepage = "https://github.com/wakatime/vim-wakatime/";
@@ -23036,7 +23036,7 @@ final: prev: {
 
   vimfiler-vim = buildVimPlugin {
     pname = "vimfiler.vim";
-    version = "0-unstable-2024-05-20";
+    version = "4.2-unstable-2024-05-20";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "vimfiler.vim";
@@ -23075,7 +23075,7 @@ final: prev: {
 
   vimproc-vim = buildVimPlugin {
     pname = "vimproc.vim";
-    version = "0-unstable-2024-09-04";
+    version = "10.0-unstable-2024-09-04";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "vimproc.vim";
@@ -23101,7 +23101,7 @@ final: prev: {
 
   vimshell-vim = buildVimPlugin {
     pname = "vimshell.vim";
-    version = "0-unstable-2025-07-09";
+    version = "9.2-unstable-2025-07-09";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "vimshell.vim";
@@ -23128,12 +23128,12 @@ final: prev: {
 
   vimtex = buildVimPlugin {
     pname = "vimtex";
-    version = "2.17-unstable-2026-03-30";
+    version = "2.17-unstable-2026-04-19";
     src = fetchFromGitHub {
       owner = "lervag";
       repo = "vimtex";
-      rev = "9306903316c3ddd250676b7cf97c84a84c9c8f99";
-      hash = "sha256-i4FrJRBT4PSFmEfRxIvilaudpRph7lNe3fr5P+u0/3k=";
+      rev = "0f42a5130432d4af2e6fd21fb93a76915ff1f090";
+      hash = "sha256-dvrSe4dxbGl+rGScQDBK0tQUz4Pr37E3V326XcFGSQg=";
     };
     meta.homepage = "https://github.com/lervag/vimtex/";
     meta.hydraPlatforms = [ ];
@@ -23167,11 +23167,11 @@ final: prev: {
 
   virt-column-nvim = buildVimPlugin {
     pname = "virt-column.nvim";
-    version = "2.0.3-unstable-2024-11-12";
+    version = "2.0.3";
     src = fetchFromGitHub {
       owner = "lukas-reineke";
       repo = "virt-column.nvim";
-      rev = "b87e3e0864211a32724a2ebf3be37e24e9e2fa99";
+      tag = "v2.0.3";
       hash = "sha256-ozrjz34YIlDziuc9KLYM9zikTlg2YKYlIewapzN/nlY=";
     };
     meta.homepage = "https://github.com/lukas-reineke/virt-column.nvim/";
@@ -23193,11 +23193,11 @@ final: prev: {
 
   vis = buildVimPlugin {
     pname = "vis";
-    version = "20-unstable-2013-04-26";
+    version = "20";
     src = fetchFromGitHub {
       owner = "vim-scripts";
       repo = "vis";
-      rev = "6a87efbfbd97238716b602c2b53564aa6329b5de";
+      tag = "20";
       hash = "sha256-scElpk70TYfSfDA4BI73SZyO0RhCEUbEADpYWp9o4a0=";
     };
     meta.homepage = "https://github.com/vim-scripts/vis/";
@@ -23375,11 +23375,11 @@ final: prev: {
 
   whitespace-nvim = buildVimPlugin {
     pname = "whitespace.nvim";
-    version = "0.4.2-unstable-2025-03-14";
+    version = "0.4.2";
     src = fetchFromGitHub {
       owner = "johnfrankmorgan";
       repo = "whitespace.nvim";
-      rev = "8bf60b4a6892aa517a78a6014896078ae0c4c642";
+      tag = "0.4.2";
       hash = "sha256-9Dtf6x2daQ6bP7qq6jKiDY8RpKNG03r1z8AzqM6/Oaw=";
     };
     meta.homepage = "https://github.com/johnfrankmorgan/whitespace.nvim/";
@@ -23505,11 +23505,11 @@ final: prev: {
 
   wmgraphviz-vim = buildVimPlugin {
     pname = "wmgraphviz.vim";
-    version = "1.2-unstable-2018-04-26";
+    version = "1.2";
     src = fetchFromGitHub {
       owner = "wannesm";
       repo = "wmgraphviz.vim";
-      rev = "f08ff5becd1e6e81d681ff2926f2cce29f63cb18";
+      tag = "v1.2";
       hash = "sha256-VGCaaCilZf0YBTVSzXrUm3ql64vmvdS48j3/PBcFq4o=";
     };
     meta.homepage = "https://github.com/wannesm/wmgraphviz.vim/";
@@ -23609,11 +23609,11 @@ final: prev: {
 
   xmake-nvim = buildVimPlugin {
     pname = "xmake.nvim";
-    version = "3.1.4-unstable-2026-01-31";
+    version = "3.1.4";
     src = fetchFromGitHub {
       owner = "Mythos-404";
       repo = "xmake.nvim";
-      rev = "32462f8bfbb5022c0772337dbef1efbf8610b392";
+      tag = "v3.1.4";
       hash = "sha256-A40dFf85PxFCP8hh8PNLVJflBl1LRFo8J1iZbcXxmo0=";
     };
     meta.homepage = "https://github.com/Mythos-404/xmake.nvim/";
@@ -23727,12 +23727,12 @@ final: prev: {
 
   yazi-nvim = buildVimPlugin {
     pname = "yazi.nvim";
-    version = "13.1.5-unstable-2026-04-13";
+    version = "13.1.5-unstable-2026-04-19";
     src = fetchFromGitHub {
       owner = "mikavilpas";
       repo = "yazi.nvim";
-      rev = "a4c292e0cb2647773e91ae29eeb87dd26f33c6b9";
-      hash = "sha256-lqJDRFa6fLpSuG9bnAENwvOT941g+DlQmx+8xAebtNQ=";
+      rev = "bb69f7fc634a9566edba5fc0da3a2025d7ffbae0";
+      hash = "sha256-WHp/HM4AN2kZiPs7sOIAlBWM1H7KUgFGPEEioWlxFQE=";
     };
     meta.homepage = "https://github.com/mikavilpas/yazi.nvim/";
     meta.hydraPlatforms = [ ];
@@ -23740,11 +23740,11 @@ final: prev: {
 
   yescapsquit-vim = buildVimPlugin {
     pname = "yescapsquit.vim";
-    version = "0.1-unstable-2022-08-31";
+    version = "0.1";
     src = fetchFromGitHub {
       owner = "lucasew-graveyard";
       repo = "yescapsquit.vim";
-      rev = "68290b5869bebe093ccc87ee80d15688ac2b104d";
+      tag = "0.1";
       hash = "sha256-awtWWuaAoUz3MqgNb608bwFdvZ/jxBx5ijmE8H6uHfM=";
     };
     meta.homepage = "https://github.com/lucasew-graveyard/yescapsquit.vim/";
@@ -23818,11 +23818,11 @@ final: prev: {
 
   zen-mode-nvim = buildVimPlugin {
     pname = "zen-mode.nvim";
-    version = "1.4.1-unstable-2025-10-28";
+    version = "1.4.1";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "zen-mode.nvim";
-      rev = "8564ce6d29ec7554eb9df578efa882d33b3c23a7";
+      tag = "v1.4.1";
       hash = "sha256-vRJynz3bnkhfHKya+iEgm4PIEwT2P9kvkskgTt5UUU4=";
     };
     meta.homepage = "https://github.com/folke/zen-mode.nvim/";
@@ -23831,12 +23831,12 @@ final: prev: {
 
   zen-nvim = buildVimPlugin {
     pname = "zen.nvim";
-    version = "0-unstable-2026-04-12";
+    version = "0-unstable-2026-04-17";
     src = fetchFromGitHub {
       owner = "sand4rt";
       repo = "zen.nvim";
-      rev = "a4325a6052718b2ba0c56f24fe40c525c678af26";
-      hash = "sha256-x+xQmMuebs0L7czGX+rr09kRFcdmy27h+N/m8/TsO1k=";
+      rev = "8d77a06063d74393ace9a984f32c4c158dcef6ba";
+      hash = "sha256-1zLxgs1EqAoGrjIr26awTFZ+NS06Ph/SDQHczBNCsaA=";
     };
     meta.homepage = "https://github.com/sand4rt/zen.nvim/";
     meta.hydraPlatforms = [ ];
@@ -23844,11 +23844,11 @@ final: prev: {
 
   zenbones-nvim = buildVimPlugin {
     pname = "zenbones.nvim";
-    version = "4.11.0-unstable-2026-02-11";
+    version = "4.11.0";
     src = fetchFromGitHub {
       owner = "zenbones-theme";
       repo = "zenbones.nvim";
-      rev = "22b7fb75593412e0dc81b4bdefae718e9e84aa82";
+      tag = "v4.11.0";
       hash = "sha256-2fecMaB/59a/a0tUpDhipyGgwUliNf73SNTKQp3Bhck=";
     };
     meta.homepage = "https://github.com/zenbones-theme/zenbones.nvim/";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 21a1386079c9..b50e26315a48 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1385,6 +1385,8 @@ assertNoAdditions {
     nvimSkipModules = [
       # lua module '.init' not found
       "fzy.fzy-lua-native"
+      # Requires removed Neovim internal module vim.treesitter._highlight
+      "guihua.ts_obsolete.highlight"
     ];
   };
 
@@ -1832,6 +1834,16 @@ assertNoAdditions {
     };
   });
 
+  live-share-nvim = super.live-share-nvim.overrideAttrs (old: {
+    nvimSkipModules = (old.nvimSkipModules or [ ]) ++ [
+      # These modules unconditionally load OpenSSL via LuaJIT FFI and abort in
+      # the headless require check on Darwin.
+      "live-share.host"
+      "live-share.guest"
+      "live-share.collab.crypto"
+    ];
+  });
+
   lsp-format-modifications-nvim = super.lsp-format-modifications-nvim.overrideAttrs {
     dependencies = [ self.plenary-nvim ];
   };
@@ -3138,14 +3150,29 @@ assertNoAdditions {
     ];
   };
 
-  python-mode = super.python-mode.overrideAttrs {
-    postPatch = ''
+  python-mode = super.python-mode.overrideAttrs (old: {
+    postPatch = (old.postPatch or "") + ''
       # NOTE: Fix broken symlink - the pytoolconfig directory was moved to src/
       # https://github.com/python-mode/python-mode/pull/1189#issuecomment-3109528360
       rm -f pymode/libs/pytoolconfig
       ln -sf ../../submodules/pytoolconfig/src/pytoolconfig pymode/libs/pytoolconfig
+
+      # The current source tarball only ships a subset of the historical
+      # submodules, so drop the now-dangling vendored linter symlinks.
+      rm -f \
+        pymode/libs/appdirs.py \
+        pymode/libs/astroid \
+        pymode/libs/mccabe.py \
+        pymode/libs/pycodestyle.py \
+        pymode/libs/pydocstyle \
+        pymode/libs/pyflakes \
+        pymode/libs/pylama \
+        pymode/libs/pylint \
+        pymode/libs/snowballstemmer \
+        pymode/libs/toml \
+        pymode/autopep8.py
     '';
-  };
+  });
 
   pywal-nvim = super.pywal-nvim.overrideAttrs {
     # Optional feline integration
