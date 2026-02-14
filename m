From: "Ryan Whelchel" <rydwhelchel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flow-control: 0.6.0 -> 0.7.0
Date: Sat, 14 Feb 2026 16:14:52 +0000
Message-ID: <490432.patch.06b99860a5b9@nixpkgs.nixlore.dev>
In-Reply-To: <490432@nixpkgs.nixlore.dev>
References: <490432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490432/commits/06b99860a5b9e1b05d71938455a1e07acab9b805
X-GitHub-Login: rydwhelchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/fl/flow-control/build.zig.zon.nix | 71 ++++++++++++-------
 pkgs/by-name/fl/flow-control/package.nix      | 17 +++--
 2 files changed, 53 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/fl/flow-control/build.zig.zon.nix b/pkgs/by-name/fl/flow-control/build.zig.zon.nix
index 76180ab5c2a1..f72572de1e7a 100644
--- a/pkgs/by-name/fl/flow-control/build.zig.zon.nix
+++ b/pkgs/by-name/fl/flow-control/build.zig.zon.nix
@@ -86,20 +86,20 @@ let
 in
 linkFarm name [
   {
-    name = "flow_syntax-0.1.0-X8jOoU8VAQCOYNTiuB7y2aIBP1V3OXXHa8WvE3eXtpDK";
+    name = "flow_syntax-0.6.0-X8jOoWgVAQBBTuGGE9r1ECSDFzi8z6_XNCW1oF5B4fL8";
     path = fetchZigArtifact {
       name = "syntax";
-      url = "git+https://github.com/neurocyte/flow-syntax?ref=master#10b92330cf0ecaa39a52d3a8d190f7fb384b7b09";
-      hash = "sha256-w6h8KN6oNS5PPTgOfMlCz3aRH6o2CY2Fl/LnUd1PVq8=";
-      rev = "10b92330cf0ecaa39a52d3a8d190f7fb384b7b09";
+      url = "git+https://github.com/neurocyte/flow-syntax?ref=master#6992eddeb9a4a013886db0cbca2156686d01efe4";
+      hash = "sha256-TJJTGiQbdzVNQAjKg9R1NP9kXqEcMNy33rwqnQG8se4=";
+      rev = "6992eddeb9a4a013886db0cbca2156686d01efe4";
     };
   }
   {
-    name = "tree_sitter-0.22.4-150-g7e3f5726-z0LhyI7XuS7mSbx26jCz5VkJ_c1oL8vvC6WBgx0Idkpg";
+    name = "tree_sitter-0.22.4-150-g7e3f5726-z0LhyGeG1y67PeOltaplVkxRNT2jMMexQhbUlrh0vdxM";
     path = fetchZigArtifact {
       name = "tree_sitter";
-      url = "https://github.com/neurocyte/tree-sitter/releases/download/master-3cfb01c2f3349791a500f59bcc89b867d017d5b8/source.tar.gz";
-      hash = "sha256-2vIwHvTyXAjLT6qC1zrtCM1OjSJAta4z/2MkctSbl2g=";
+      url = "https://github.com/neurocyte/tree-sitter/releases/download/master-6e2827ee231e220467bf04d2a2746faff5cb204a/source.tar.gz";
+      hash = "sha256-k8eOWun2ANzWJOa8XAakXN4Vldgwzly3FESYAlsbVVw=";
     };
   }
   {
@@ -138,12 +138,21 @@ linkFarm name [
     };
   }
   {
-    name = "thespian-0.0.1-owFOjjMiBgCXFa9f0-RKTDgWwYzQp1Mnec_p6hsGXj_G";
+    name = "thespian-0.0.1-owFOjlgiBgC8w4XqkCOegxz5vMy6kNErcssWQWf2QHeE";
     path = fetchZigArtifact {
       name = "thespian";
-      url = "git+https://github.com/neurocyte/thespian?ref=master#6eadc0fe29795f88752f3b6f296dc582b16cb5a1";
-      hash = "sha256-+Jlg6ai/C0/0/Ou4b/SErtQR8AkEylG0kNwA+qw9bDU=";
-      rev = "6eadc0fe29795f88752f3b6f296dc582b16cb5a1";
+      url = "git+https://github.com/neurocyte/thespian?ref=master#7da13f44e8462d1ac0cac87c6f00cc4fcb62b0f9";
+      hash = "sha256-FDrgVtZQg+sFsMYE2TGOv1Xl6QqzE8+WtuKRulVnKjo=";
+      rev = "7da13f44e8462d1ac0cac87c6f00cc4fcb62b0f9";
+    };
+  }
+  {
+    name = "cbor-1.0.0-RcQE_HwwAQAiNkKC9ezLxHUMkWgHeVa3QyTfv4hi3VZR";
+    path = fetchZigArtifact {
+      name = "cbor";
+      url = "git+https://github.com/neurocyte/cbor?ref=master#b6fc137250b7d3f70459652ee78c7b6cd9ad2826";
+      hash = "sha256-axyiz0+WqM9HCz9xbyl/UtdwJsKC/LIiQPZn/SdzxDU=";
+      rev = "b6fc137250b7d3f70459652ee78c7b6cd9ad2826";
     };
   }
   {
@@ -173,11 +182,11 @@ linkFarm name [
     };
   }
   {
-    name = "N-V-__8AAKhUIwB6OywBocsytyvp6XiVu4fZwzFJHjumxGLY";
+    name = "N-V-__8AAOKzJACguNxU76WX9M7RIhOYGuLnlasJ1-GDdhqT";
     path = fetchZigArtifact {
       name = "themes";
-      url = "https://github.com/neurocyte/flow-themes/releases/download/master-638f6f95c391420f0f140599ed5f87cc37834559/flow-themes.tar.gz";
-      hash = "sha256-CnG0htnCQBoyMGXGguyRUonbseBAgSKwWTm3pH6CXks=";
+      url = "https://github.com/neurocyte/flow-themes/releases/download/master-c6c7f18cfb2e3945cd0b71dab24271465074dbc3/flow-themes.tar.gz";
+      hash = "sha256-h4oVrZqXwsQa57ywc8Ez7c2Fur4MhyJ8xyRTpKUJh9E=";
     };
   }
   {
@@ -189,29 +198,30 @@ linkFarm name [
     };
   }
   {
-    name = "vaxis-0.5.1-BWNV_PIfCQBrMQyEAPPSOyupQYEud7vTs0jXEq5drkC9";
+    name = "vaxis-0.5.1-BWNV_PJJCQArtOy_n76jGWoqoBpnM5FKElA_i1IaYYcF";
     path = fetchZigArtifact {
       name = "vaxis";
-      url = "git+https://github.com/neurocyte/libvaxis?ref=main#4debeaf0774a6db5de8bab212335fae795086035";
-      hash = "sha256-bfcOR5vzytKHbQHR6z71G+GE+iuEUuM23+38y6V+6Ss=";
-      rev = "4debeaf0774a6db5de8bab212335fae795086035";
+      url = "git+https://github.com/neurocyte/libvaxis?ref=main#95034c7114601178467b42e69588cdd4c1d39eb1";
+      hash = "sha256-IuToUtK3WdoOy+UzYy5OlXNR5E3DUSO5VwZvSIF28qc=";
+      rev = "95034c7114601178467b42e69588cdd4c1d39eb1";
     };
   }
   {
-    name = "zigimg-0.1.0-8_eo2vHnEwCIVW34Q14Ec-xUlzIoVg86-7FU2ypPtxms";
+    name = "zigimg-0.1.0-8_eo2vUZFgAAtN1c6dAO5DdqL0d4cEWHtn6iR5ucZJti";
     path = fetchZigArtifact {
       name = "zigimg";
-      url = "https://github.com/ivanstepanovftw/zigimg/archive/d7b7ab0ba0899643831ef042bd73289510b39906.tar.gz";
-      hash = "sha256-LB7Xa6KzVRRUSwwnyWM+y6fDG+kIDjfnoBDJO1obxVM=";
+      url = "git+https://github.com/zigimg/zigimg#eab2522c023b9259db8b13f2f90d609b7437e5f6";
+      hash = "sha256-e42T/ZmRzuzWAhwWkcWScukcOd6rNZ1VK1wk0XGTVKs=";
+      rev = "eab2522c023b9259db8b13f2f90d609b7437e5f6";
     };
   }
   {
-    name = "zg-0.15.2-oGqU3AtAtAI7gs7zPvzg2_TlVIqi9wCNEw7DLvD5OvDN";
+    name = "uucode-0.1.0-ZZjBPj96QADXyt5sqwBJUnhaDYs_qBeeKijZvlRa0eqM";
     path = fetchZigArtifact {
-      name = "zg";
-      url = "git+https://codeberg.org/neurocyte/zg?ref=master#cdcab8b9ea3458efd710008055d993c5dbdb1af7";
-      hash = "sha256-dCaDTiZX62SZfJHMZn2IfwADbRegpNIM7u/dBPZ580k=";
-      rev = "cdcab8b9ea3458efd710008055d993c5dbdb1af7";
+      name = "uucode";
+      url = "git+https://github.com/jacobsandlund/uucode#5f05f8f83a75caea201f12cc8ea32a2d82ea9732";
+      hash = "sha256-sHPh+TQSdUGus/QTbj7KSJJkTuNTrK4VNmQDjS30Lf8=";
+      rev = "5f05f8f83a75caea201f12cc8ea32a2d82ea9732";
     };
   }
   {
@@ -232,4 +242,13 @@ linkFarm name [
       rev = "5587b16fa040573846a6bf531301f6206d31a6bf";
     };
   }
+  {
+    name = "diffz-0.0.1-G2tlIezMAQBwGNGDs7Hn_N25dWSjEzgR_FAx9GFAvCuZ";
+    path = fetchZigArtifact {
+      name = "diffz";
+      url = "git+https://github.com/ziglibs/diffz.git#fbdf690b87db6b1142bbce6d4906f90b09ce60bb";
+      hash = "sha256-zzKnlKQ0Sz8aqJifSSlZImU3jY3QXLBDIfVDBmKcpVc=";
+      rev = "fbdf690b87db6b1142bbce6d4906f90b09ce60bb";
+    };
+  }
 ]
diff --git a/pkgs/by-name/fl/flow-control/package.nix b/pkgs/by-name/fl/flow-control/package.nix
index a6030765597d..140ef9992440 100644
--- a/pkgs/by-name/fl/flow-control/package.nix
+++ b/pkgs/by-name/fl/flow-control/package.nix
@@ -8,21 +8,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flow-control";
-  version = "0.6.0";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "neurocyte";
     repo = "flow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-868FK3wr/fjXzrQJ4YVDBvzNuX818lufEx/K0fvJdWo=";
+    hash = "sha256-89tFSZRLJeenKgqT4J0I93rNXLDZ9dDgG4BlGqvXnwE=";
+  };
+
+  deps = callPackage ./build.zig.zon.nix {
+    zig = zig_0_15;
   };
-  postConfigure = ''
-    ln -s ${
-      callPackage ./build.zig.zon.nix {
-        zig = zig_0_15;
-      }
-    } $ZIG_GLOBAL_CACHE_DIR/p
-  '';
 
   nativeBuildInputs = [ zig_0_15 ];
 
@@ -30,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontSetZigDefaultFlags = true;
   zigBuildFlags = [
+    "--system"
+    "${finalAttrs.deps}"
     "-Dcpu=baseline"
     "-Doptimize=ReleaseSafe"
   ];
