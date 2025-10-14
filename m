From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.mathcomp: 2.4.0 -> 2.5.0
Date: Tue, 14 Oct 2025 06:27:45 +0000
Message-ID: <451885.patch.65fb0bd61387@nixpkgs.nixlore.dev>
In-Reply-To: <451885@nixpkgs.nixlore.dev>
References: <451885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451885/commits/65fb0bd61387f5e96b211825f031060e3b614e2d
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/coquelicot/default.nix        |  2 +
 .../coq-modules/deriving/default.nix          |  2 +-
 .../coq-modules/extructures/default.nix       |  2 +-
 .../coq-modules/fcsl-pcm/default.nix          |  2 +-
 .../coq-modules/fourcolor/default.nix         |  2 +
 pkgs/development/coq-modules/gaia/default.nix |  2 +-
 .../coq-modules/graph-theory/default.nix      |  2 +
 .../coq-modules/mathcomp-analysis/default.nix |  4 ++
 .../mathcomp-bigenough/default.nix            |  2 +
 .../coq-modules/mathcomp-finmap/default.nix   |  2 +
 .../coq-modules/mathcomp-infotheo/default.nix |  4 +-
 .../coq-modules/mathcomp-tarjan/default.nix   |  2 +
 .../coq-modules/mathcomp-zify/default.nix     |  2 +
 .../coq-modules/mathcomp/default.nix          |  2 +
 .../coq-modules/multinomials/default.nix      |  2 +-
 .../coq-modules/odd-order/default.nix         | 38 +++++++++++--------
 .../coq-modules/reglang/default.nix           |  2 +-
 .../coq-modules/ssprove/default.nix           |  4 +-
 .../coq-modules/validsdp/default.nix          |  4 +-
 .../coq-modules/wasmcert/default.nix          |  2 +-
 20 files changed, 58 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/coq-modules/coquelicot/default.nix b/pkgs/development/coq-modules/coquelicot/default.nix
index ac3fd2e054f6..d88ea8fd861a 100644
--- a/pkgs/development/coq-modules/coquelicot/default.nix
+++ b/pkgs/development/coq-modules/coquelicot/default.nix
@@ -19,6 +19,7 @@ mkCoqDerivation {
     in
     with lib.versions;
     lib.switch coq.coq-version [
+      (case (range "8.12" "9.1") "3.4.4")
       (case (range "8.12" "9.1") "3.4.3")
       (case (range "8.12" "8.20") "3.4.2")
       (case (range "8.12" "8.18") "3.4.0")
@@ -27,6 +28,7 @@ mkCoqDerivation {
       (case (range "8.8" "8.13") "3.1.0")
       (case (range "8.5" "8.9") "3.0.2")
     ] null;
+  release."3.4.4".sha256 = "sha256-xuL1ZpAfiBvQwXGjS7aN2N7KqSZlw+ywB8HvL9/Bjqs=";
   release."3.4.3".sha256 = "sha256-bzzAIENU2OYTtmdBU9Xw8zyBvz9vqTiqjWSm7RnXXRA=";
   release."3.4.2".sha256 = "sha256-aBTF8ZKu67Rb3ryCqFyejUXf/65KgG8i5je/ZMFSrj4=";
   release."3.4.1".sha256 = "sha256-REhvIBl3EaL8CQqI34Gn7Xjf9NhPI3nrUAO26pSLbm0=";
diff --git a/pkgs/development/coq-modules/deriving/default.nix b/pkgs/development/coq-modules/deriving/default.nix
index 7d16303e3c3e..33aeb288dbdb 100644
--- a/pkgs/development/coq-modules/deriving/default.nix
+++ b/pkgs/development/coq-modules/deriving/default.nix
@@ -26,7 +26,7 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version ssreflect.version ]
       [
-        (case (range "8.17" "9.1") (range "2.0.0" "2.4.0") "0.2.2")
+        (case (range "8.17" "9.1") (range "2.0.0" "2.5.0") "0.2.2")
         (case (range "8.17" "9.0") (range "2.0.0" "2.3.0") "0.2.1")
         (case (range "8.17" "8.20") (range "2.0.0" "2.2.0") "0.2.0")
         (case (range "8.11" "8.20") (isLe "2.0.0") "0.1.1")
diff --git a/pkgs/development/coq-modules/extructures/default.nix b/pkgs/development/coq-modules/extructures/default.nix
index d6432001f6b8..d4f03540d193 100644
--- a/pkgs/development/coq-modules/extructures/default.nix
+++ b/pkgs/development/coq-modules/extructures/default.nix
@@ -26,7 +26,7 @@
     lib.switch
       [ coq.coq-version mathcomp-boot.version ]
       [
-        (case (range "8.17" "9.1") (range "2.0.0" "2.4.0") "0.5.0")
+        (case (range "8.17" "9.1") (range "2.0.0" "2.5.0") "0.5.0")
         (case (range "8.17" "8.20") (range "2.0.0" "2.3.0") "0.4.0")
         (case (range "8.11" "8.20") (range "1.12.0" "1.19.0") "0.3.1")
         (case (range "8.11" "8.14") (isLe "1.12.0") "0.3.0")
diff --git a/pkgs/development/coq-modules/fcsl-pcm/default.nix b/pkgs/development/coq-modules/fcsl-pcm/default.nix
index 8b32371446d3..b281d2bba160 100644
--- a/pkgs/development/coq-modules/fcsl-pcm/default.nix
+++ b/pkgs/development/coq-modules/fcsl-pcm/default.nix
@@ -26,7 +26,7 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version mathcomp-algebra.version ]
       [
-        (case (range "9.0" "9.1") (range "2.4.0" "2.4.0") "2.2.0")
+        (case (range "9.0" "9.1") (range "2.4.0" "2.5.0") "2.2.0")
       ]
       null;
   release."2.2.0".sha256 = "sha256-VnfK+RHWiq27hxEJ9stpVp609/dMiPH6UHFhzaHdAnM=";
diff --git a/pkgs/development/coq-modules/fourcolor/default.nix b/pkgs/development/coq-modules/fourcolor/default.nix
index 7270ac6ffd14..4efcc62b36f8 100644
--- a/pkgs/development/coq-modules/fourcolor/default.nix
+++ b/pkgs/development/coq-modules/fourcolor/default.nix
@@ -19,6 +19,7 @@ mkCoqDerivation {
   release."1.3.1".sha256 = "sha256-wBizm1hJXPYBu0tHFNScQHd22FebsJYoggT5OlhY/zM=";
   release."1.4.0".sha256 = "sha256-8TtNPEbp3uLAH+MjOKiTZHOjPb3vVYlabuqsdWxbg80=";
   release."1.4.1".sha256 = "sha256-0UASpo9CdpvidRv33BDWrevo+NSOhxLQFPCJAWPXf+s=";
+  release."1.4.2".sha256 = "sha256-d5J8j8gi6siwCLevM6y8Hf2rTB/HEfh72LLk0Qlzr0c=";
 
   inherit version;
   defaultVersion =
@@ -35,6 +36,7 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version mathcomp.version ]
       [
+        (case (isGe "8.20") (isGe "2.4") "1.4.2")
         (case (isGe "8.16") (isGe "2.0") "1.4.1")
         (case (isGe "8.16") "2.0.0" "1.3.0")
         (case (isGe "8.11") (range "1.12" "1.19") "1.2.5")
diff --git a/pkgs/development/coq-modules/gaia/default.nix b/pkgs/development/coq-modules/gaia/default.nix
index 7fbebdc5e2ce..1ebc5ffee1c6 100644
--- a/pkgs/development/coq-modules/gaia/default.nix
+++ b/pkgs/development/coq-modules/gaia/default.nix
@@ -35,7 +35,7 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version mathcomp.version ]
       [
-        (case (range "8.16" "9.1") (range "2.0" "2.4") "2.3")
+        (case (range "8.16" "9.1") (range "2.0" "2.5") "2.3")
         (case (range "8.16" "9.0") (range "2.0" "2.3") "2.2")
         (case (range "8.10" "8.18") (range "1.12.0" "1.18.0") "1.17")
         (case (range "8.10" "8.12") "1.11.0" "1.11")
diff --git a/pkgs/development/coq-modules/graph-theory/default.nix b/pkgs/development/coq-modules/graph-theory/default.nix
index f600a46b4a93..ceddcd2fc3e7 100644
--- a/pkgs/development/coq-modules/graph-theory/default.nix
+++ b/pkgs/development/coq-modules/graph-theory/default.nix
@@ -19,6 +19,7 @@ mkCoqDerivation {
   release."0.9.3".sha256 = "sha256-9WX3gsw+4btJLqcGg2W+7Qy+jaZtkfw7vCp8sXYmaWw=";
   release."0.9.4".sha256 = "sha256-fXTAsRdPisNhg8Umaa7S7gZ1M8zuPGg426KP9fAkmXQ=";
   release."0.9.6".sha256 = "sha256-fvGb970tRE4xj1pBIhNBDaqssDd6kNQ/+s0c+aOO5IE=";
+  release."0.9.7".sha256 = "sha256-rAZn326EdmS8fjGjk785BSJBFSpol6suwD3zO/tCBgk=";
 
   releaseRev = v: "v${v}";
 
@@ -37,6 +38,7 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version mathcomp.version ]
       [
+        (case (range "8.18" "9.1") (range "2.1.0" "2.5.0") "0.9.7")
         (case (range "8.18" "9.0") (range "2.0.0" "2.4.0") "0.9.6")
         (case (range "8.16" "8.19") (range "2.0.0" "2.3.0") "0.9.4")
         (case (range "8.16" "8.18") (range "2.0.0" "2.1.0") "0.9.3")
diff --git a/pkgs/development/coq-modules/mathcomp-analysis/default.nix b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
index 436932fdff9e..a60b2459fd3e 100644
--- a/pkgs/development/coq-modules/mathcomp-analysis/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
@@ -16,6 +16,8 @@ let
   repo = "analysis";
   owner = "math-comp";
 
+  release."1.14.0".sha256 = "sha256-FFcfxnF1wtz2e9Rdqu4Wd0rtLW0DYoXswCTji//RSCQ=";
+  release."1.13.0".sha256 = "sha256-nn2gl6cAO93QEdMvLGlB9WAPddQiOdeRtk1pLO+gxII=";
   release."1.12.0".sha256 = "sha256-PF10NlZ+aqP3PX7+UsZwgJT9PEaDwzvrS/ZGzjP64Wo=";
   release."1.11.0".sha256 = "sha256-1apbzBvaLNw/8ARLUhGGy89CyXW+/6O4ckdxKPraiVc=";
   release."1.9.0".sha256 = "sha256-zj7WSDUg8ISWxcipGpjEwvvnLp1g8nm23BZiib/15+g=";
@@ -58,6 +60,8 @@ let
     lib.switch
       [ coq.coq-version mathcomp.version ]
       [
+        (case (range "8.20" "9.1") (range "2.4.0" "2.5.0") "1.14.0")
+        (case (range "8.20" "9.1") (range "2.1.0" "2.4.0") "1.13.0")
         (case (range "8.20" "9.1") (range "2.1.0" "2.4.0") "1.12.0")
         (case (range "8.19" "8.20") (range "2.1.0" "2.3.0") "1.9.0")
         (case (range "8.17" "8.20") (range "2.0.0" "2.2.0") "1.1.0")
diff --git a/pkgs/development/coq-modules/mathcomp-bigenough/default.nix b/pkgs/development/coq-modules/mathcomp-bigenough/default.nix
index cd92a0257510..0d890af79364 100644
--- a/pkgs/development/coq-modules/mathcomp-bigenough/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-bigenough/default.nix
@@ -19,6 +19,7 @@ mkCoqDerivation {
     "1.0.0".sha256 = "10g0gp3hk7wri7lijkrqna263346wwf6a3hbd4qr9gn8hmsx70wg";
     "1.0.1".sha256 = "sha256:02f4dv4rz72liciwxb2k7acwx6lgqz4381mqyq5854p3nbyn06aw";
     "1.0.2".sha256 = "sha256-fJ/5xr91VtvpIoaFwb3PlnKl6UHG6GEeBRVGZrVLMU0=";
+    "1.0.3".sha256 = "sha256-9ObUoaavnninL72r5iqkLz7lJBpcKXXi8LXKGhgx/N4=";
   };
   inherit version;
   defaultVersion =
@@ -27,6 +28,7 @@ mkCoqDerivation {
     in
     with lib.versions;
     lib.switch coq.coq-version [
+      (case (range "8.10" "9.1") "1.0.3")
       (case (range "8.10" "9.1") "1.0.2")
       (case (range "8.5" "8.14") "1.0.0")
     ] null;
diff --git a/pkgs/development/coq-modules/mathcomp-finmap/default.nix b/pkgs/development/coq-modules/mathcomp-finmap/default.nix
index 01c1c02fd63c..3aab002a5897 100644
--- a/pkgs/development/coq-modules/mathcomp-finmap/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-finmap/default.nix
@@ -29,6 +29,7 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version mathcomp-boot.version ]
       [
+        (case (range "8.20" "9.1") (range "2.3" "2.5") "2.2.2")
         (case (range "8.20" "9.1") (range "2.3" "2.4") "2.2.0")
         (case (range "8.16" "9.0") (range "2.0" "2.3") "2.1.0")
         (case (range "8.16" "8.18") (range "2.0" "2.1") "2.0.0")
@@ -43,6 +44,7 @@ mkCoqDerivation {
       ]
       null;
   release = {
+    "2.2.2".sha256 = "sha256-G5fSdx4MhOXtQ2H8lpyK5FuIbWAZNc7vRL3hcYmGA2o=";
     "2.2.0".sha256 = "sha256-oDQEZOutrJxmN8FvzovUIhqw0mwc8Ej7thrieJrW8BY=";
     "2.1.0".sha256 = "sha256-gh0cnhdVDyo+D5zdtxLc10kGKQLQ3ITzHnMC45mCtpY=";
     "2.0.0".sha256 = "sha256-0Wr1ZUYVuZH74vawO4EZlZ+K3kq+s1xEz/BfzyKj+wk=";
diff --git a/pkgs/development/coq-modules/mathcomp-infotheo/default.nix b/pkgs/development/coq-modules/mathcomp-infotheo/default.nix
index 4ed3e501f30a..c8c980583824 100644
--- a/pkgs/development/coq-modules/mathcomp-infotheo/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-infotheo/default.nix
@@ -32,7 +32,8 @@
     lib.switch
       [ coq.coq-version mathcomp-analysis.version ]
       [
-        (case (range "8.20" "8.20") (isGe "1.12") "0.9.4")
+        (case (range "8.20" "9.1") (isGe "1.12") "0.9.6")
+        (case (range "8.20" "8.20") (range "1.12" "1.13") "0.9.4")
         (case (range "8.19" "8.20") (range "1.10" "1.11") "0.9.3")
         (case (range "8.19" "8.20") (isGe "1.9") "0.9.1")
         (case (range "8.19" "8.20") (isGe "1.7") "0.7.7")
@@ -45,6 +46,7 @@
         (case (range "8.15" "8.16") (range "0.5.4" "0.6.5") "0.5.1")
       ]
       null;
+  release."0.9.6".sha256 = "sha256-7gwtqTzMMEhUDz2XdxamAqjSdST0HrbWJHQ/YTDRR5E=";
   release."0.9.4".sha256 = "sha256-btHOBNMdXvlG2jxC04+4qmIjeyuaqtyugm2Ruj3lQr8=";
   release."0.9.3".sha256 = "sha256-8+cnVKNAvZ3MVV3BpS8UmCIxJphsQRBv3swek1eEBjE=";
   release."0.9.1".sha256 = "sha256-WI20HxMHr1ZUwOGPIUl+nRI8TxVUa2+F1xcGjRDHO9g=";
diff --git a/pkgs/development/coq-modules/mathcomp-tarjan/default.nix b/pkgs/development/coq-modules/mathcomp-tarjan/default.nix
index 27fbe39d0976..a4c3ee1a377c 100644
--- a/pkgs/development/coq-modules/mathcomp-tarjan/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-tarjan/default.nix
@@ -31,12 +31,14 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version mathcomp-ssreflect.version ]
       [
+        (case (range "8.16" "9.1") (range "2.0.0" "2.5.0") "1.0.4")
         (case (range "8.16" "9.1") (range "2.0.0" "2.4.0") "1.0.3")
         (case (range "8.16" "9.0") (range "2.0.0" "2.3.0") "1.0.2")
         (case (range "8.12" "8.18") (range "1.12.0" "1.17.0") "1.0.1")
         (case (range "8.10" "8.16") (range "1.12.0" "1.17.0") "1.0.0")
       ]
       null;
+  release."1.0.4".sha256 = "sha256-fvE53jJe7/kQUI+lhO6lKdWfsFfRjOk2YGOcHUoJ6BU=";
   release."1.0.3".sha256 = "sha256-5lpOCDyH6NFzGLvnXHHAnR7Qv5oXsUyC8TLBFrIiBag=";
   release."1.0.2".sha256 = "sha256-U20xgA+e9KTRdvILD1cxN6ia+dlA8uBTIbc4QlKz9ss=";
   release."1.0.1".sha256 = "sha256-utNjFCAqC5xOuhdyKhfMZkRYJD0xv9Gt6U3ZdQ56mek=";
diff --git a/pkgs/development/coq-modules/mathcomp-zify/default.nix b/pkgs/development/coq-modules/mathcomp-zify/default.nix
index 38546c55d36d..e1e7f4a74ca6 100644
--- a/pkgs/development/coq-modules/mathcomp-zify/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-zify/default.nix
@@ -33,6 +33,7 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version mathcomp-algebra.version ]
       [
+        (case (range "8.18" "9.1") (isGe "2.3.0") "1.6.0+2.3+8.18")
         (case (range "8.16" "9.1") (isGe "2.0.0") "1.5.0+2.0+8.16")
         (case (range "8.13" "8.20") (range "1.12" "1.19.0") "1.3.0+1.12+8.13")
         (case (range "8.13" "8.16") (range "1.12" "1.17.0") "1.1.0+1.12+8.13")
@@ -43,6 +44,7 @@ mkCoqDerivation {
   release."1.1.0+1.12+8.13".sha256 = "1plf4v6q5j7wvmd5gsqlpiy0vwlw6hy5daq2x42gqny23w9mi2pr";
   release."1.3.0+1.12+8.13".sha256 = "sha256-ebfY8HatP4te44M6o84DSLpDCkMu4IroPCy+HqzOnTE=";
   release."1.5.0+2.0+8.16".sha256 = "sha256-boBYGvXdGFc6aPnjgSZYSoW4kmN5khtNrSV3DUv9DqM=";
+  release."1.6.0+2.3+8.18".sha256 = "sha256-rI5ZWtgO0a2sxCVChTdASxWxhgYEbM4OhC0dnSMRzZ8=";
 
   propagatedBuildInputs = [
     mathcomp-boot
diff --git a/pkgs/development/coq-modules/mathcomp/default.nix b/pkgs/development/coq-modules/mathcomp/default.nix
index 48cecdce4b30..e126fcf65481 100644
--- a/pkgs/development/coq-modules/mathcomp/default.nix
+++ b/pkgs/development/coq-modules/mathcomp/default.nix
@@ -35,6 +35,7 @@ let
       inherit (lib.versions) range;
     in
     lib.switch coq.coq-version [
+      (case (range "8.20" "9.1") "2.5.0")
       (case (range "8.20" "9.1") "2.4.0")
       (case (range "8.19" "9.0") "2.3.0")
       (case (range "8.17" "8.20") "2.2.0")
@@ -56,6 +57,7 @@ let
       (case (range "8.5" "8.7") "1.6.4")
     ] null;
   release = {
+    "2.5.0".sha256 = "sha256-M/6IP4WhTQ4j2Bc8nXBXjSjWO08QzNIYI+a2owfOh+8=";
     "2.4.0".sha256 = "sha256-A1XgLLwZRvKS8QyceCkSQa7ue6TYyf5fMft5gSx9NOs=";
     "2.3.0".sha256 = "sha256-wa6OBig8rhAT4iwupSylyCAMhO69rADa0MQIX5zzL+Q=";
     "2.2.0".sha256 = "sha256-SPyWSI5kIP5w7VpgnQ4vnK56yEuWnJylNQOT7M77yoQ=";
diff --git a/pkgs/development/coq-modules/multinomials/default.nix b/pkgs/development/coq-modules/multinomials/default.nix
index 71a90d0dead1..80ee8d4a46d2 100644
--- a/pkgs/development/coq-modules/multinomials/default.nix
+++ b/pkgs/development/coq-modules/multinomials/default.nix
@@ -33,7 +33,7 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version mathcomp.version ]
       [
-        (case (range "8.18" "9.1") (range "2.1.0" "2.4.0") "2.4.0")
+        (case (range "8.18" "9.1") (range "2.1.0" "2.5.0") "2.4.0")
         (case (range "8.17" "9.0") (range "2.1.0" "2.3.0") "2.3.0")
         (case (range "8.17" "8.20") (isGe "2.1.0") "2.2.0")
         (case (range "8.16" "8.18") "2.1.0" "2.1.0")
diff --git a/pkgs/development/coq-modules/odd-order/default.nix b/pkgs/development/coq-modules/odd-order/default.nix
index 82c0272c16f3..907828d3c06a 100644
--- a/pkgs/development/coq-modules/odd-order/default.nix
+++ b/pkgs/development/coq-modules/odd-order/default.nix
@@ -1,7 +1,8 @@
 {
   lib,
+  coq,
   mkCoqDerivation,
-  mathcomp,
+  mathcomp-character,
   version ? null,
 }:
 
@@ -9,6 +10,7 @@ mkCoqDerivation {
   pname = "odd-order";
   owner = "math-comp";
 
+  release."2.3.0".sha256 = "sha256-53FG8I9O+tsIlmaa9qy6VYyJNwWfGmhavKhbZ0VqAGc=";
   release."2.2.0".sha256 = "sha256-z0C7+wtY8NpoT8wYqHiy8mB2HPYAeJndzDmf7Bb0mg8=";
   release."2.1.0".sha256 = "sha256-TPlaQbO0yXEpUgy3rlCx/w1MSLECJk5tdU26fAGe48Q=";
   release."1.14.0".sha256 = "0iln70npkvixqyz469l6nry545a15jlaix532i1l7pzfkqqn6v68";
@@ -19,25 +21,29 @@ mkCoqDerivation {
   inherit version;
   defaultVersion =
     let
-      case = case: out: { inherit case out; };
+      case = coq: mc: out: {
+        cases = [
+          coq
+          mc
+        ];
+        inherit out;
+      };
     in
     with lib.versions;
-    lib.switch mathcomp.character.version [
-      (case (range "2.2.0" "2.4.0") "2.2.0")
-      (case (range "2.1.0" "2.3.0") "2.1.0")
-      (case (range "1.13.0" "1.15.0") "1.14.0")
-      (case (range "1.12.0" "1.14.0") "1.13.0")
-      (case (range "1.10.0" "1.12.0") "1.12.0")
-    ] null;
+    lib.switch
+      [ coq.coq-version mathcomp-character.version ]
+      [
+        (case (range "9.0" "9.1") (range "2.5" "2.5") "2.3.0")
+        (case (range "8.16" "9.1") (range "2.2.0" "2.4.0") "2.2.0")
+        (case (range "8.16" "9.0") (range "2.1.0" "2.3.0") "2.1.0")
+        (case (range "8.11" "8.16") (range "1.13.0" "1.15.0") "1.14.0")
+        (case (range "8.10" "8.15") (range "1.12.0" "1.14.0") "1.13.0")
+        (case (range "8.10" "8.14") (range "1.10.0" "1.12.0") "1.12.0")
+      ]
+      null;
 
   propagatedBuildInputs = [
-    mathcomp.character
-    mathcomp.boot
-    mathcomp.fingroup
-    mathcomp.algebra
-    mathcomp.solvable
-    mathcomp.field
-    mathcomp.all
+    mathcomp-character
   ];
 
   meta = with lib; {
diff --git a/pkgs/development/coq-modules/reglang/default.nix b/pkgs/development/coq-modules/reglang/default.nix
index 47a255a8cdcf..44f5cfc31f78 100644
--- a/pkgs/development/coq-modules/reglang/default.nix
+++ b/pkgs/development/coq-modules/reglang/default.nix
@@ -33,7 +33,7 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version mathcomp.version ]
       [
-        (case (range "8.16" "9.1") (range "2.0.0" "2.4.0") "1.2.2")
+        (case (range "8.16" "9.1") (range "2.0.0" "2.5.0") "1.2.2")
         (case (range "8.16" "9.0") (range "2.0.0" "2.3.0") "1.2.1")
         (case (range "8.16" "8.18") (range "2.0.0" "2.1.0") "1.2.0")
         (case (range "8.10" "8.20") (isLt "2.0.0") "1.1.3")
diff --git a/pkgs/development/coq-modules/ssprove/default.nix b/pkgs/development/coq-modules/ssprove/default.nix
index 1b8ad91a51b9..c4e82d9a249a 100644
--- a/pkgs/development/coq-modules/ssprove/default.nix
+++ b/pkgs/development/coq-modules/ssprove/default.nix
@@ -31,7 +31,8 @@
     lib.switch
       [ coq.coq-version mathcomp-boot.version ]
       [
-        (case (range "8.18" "9.0") (range "2.3.0" "2.4.0") "0.2.4")
+        (case (range "8.20" "9.1") (range "2.3.0" "2.5.0") "0.3.0")
+        (case (range "8.18" "9.1") (range "2.3.0" "2.4.0") "0.2.4")
         (case (range "8.18" "8.20") (range "2.3.0" "2.3.0") "0.2.3")
         (case (range "8.18" "8.20") (range "2.1.0" "2.2.0") "0.2.2")
         # This is the original dependency:
@@ -47,6 +48,7 @@
 
   releaseRev = v: "v${v}";
 
+  release."0.3.0".sha256 = "sha256-ioPqavLOc8ZEzroalLR4dpqDbnOyzzOmWSF9+J1yPdQ=";
   release."0.2.4".sha256 = "sha256-uglr47aDgSkKi2JyVyN+2BrokZISZUAE8OUylGjy7ds=";
   release."0.2.3".sha256 = "sha256-Y3dmNIF36IuIgrVILteofOv8e5awKfq93S4YN7enswI=";
   release."0.2.2".sha256 = "sha256-tBF8equJd6hKZojpe+v9h6Tg9xEnMTVFgOYK7ZnMfxk=";
diff --git a/pkgs/development/coq-modules/validsdp/default.nix b/pkgs/development/coq-modules/validsdp/default.nix
index 3668b2a393ee..a1ae9dafa4a8 100644
--- a/pkgs/development/coq-modules/validsdp/default.nix
+++ b/pkgs/development/coq-modules/validsdp/default.nix
@@ -32,11 +32,13 @@ let
     lib.switch
       [ coq.coq-version mathcomp.version ]
       [
-        (case (range "9.0" "9.1") (isGe "2.3.0") "1.1.0")
+        (case (range "9.0" "9.1") (isGe "2.3.0") "1.1.1")
+        (case (range "9.0" "9.1") (range "2.3.0" "2.4.0") "1.1.0")
       ]
       null;
   release = {
     "1.1.0".sha256 = "sha256-lbESAFBEBpOShNFh6RZQYPLRhdqYvdKBrxJOMy2L+Ws=";
+    "1.1.1".sha256 = "sha256-B+Gy16WjBqqNHvjLE6nBV/ulfDVZUWwA5FO07XnqC60=";
   };
   releaseRev = v: "v${v}";
 
diff --git a/pkgs/development/coq-modules/wasmcert/default.nix b/pkgs/development/coq-modules/wasmcert/default.nix
index 124e78b285b8..2e9782e2af13 100644
--- a/pkgs/development/coq-modules/wasmcert/default.nix
+++ b/pkgs/development/coq-modules/wasmcert/default.nix
@@ -32,7 +32,7 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version mathcomp-boot.version ]
       [
-        (case (range "8.20" "9.0") (isEq "2.4") "2.2.0")
+        (case (range "8.20" "9.0") (isGe "2.4") "2.2.0")
       ]
       null;
 
