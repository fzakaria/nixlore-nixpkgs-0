From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libagar: fix conflicting types compilation error
Date: Fri, 22 May 2026 13:41:48 +0000
Message-ID: <523040.patch.1c0fd758f81a@nixpkgs.nixlore.dev>
In-Reply-To: <523040@nixpkgs.nixlore.dev>
References: <523040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523040/commits/1c0fd758f81a9b2ad6674ad155e724cebc0f573d
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 .../li/libagar/fix-conflicting-types.patch    | 26 +++++++++++++++++++
 pkgs/by-name/li/libagar/package.nix           |  4 +++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/li/libagar/fix-conflicting-types.patch

diff --git a/pkgs/by-name/li/libagar/fix-conflicting-types.patch b/pkgs/by-name/li/libagar/fix-conflicting-types.patch
new file mode 100644
index 000000000000..0de03c279f4e
--- /dev/null
+++ b/pkgs/by-name/li/libagar/fix-conflicting-types.patch
@@ -0,0 +1,26 @@
+--- a/math/m_sparse_factor.c
++++ b/math/m_sparse_factor.c
+@@ -1236,7 +1236,6 @@ int  I, NumberOfTies = 0;
+ ElementPtr  ChosenPivot, TiedElements[MAX_MARKOWITZ_TIES + 1];
+ RealNumber  Magnitude, LargestInCol, Ratio, MaxRatio;
+ RealNumber  LargestOffDiagonal;
+-RealNumber  FindBiggestInColExclude();
+ 
+ /* Begin `QuicklySearchDiagonal'. */
+     NumberOfTies = -1;
+@@ -1434,7 +1433,6 @@ register  ElementPtr  pDiag;
+ int  I;
+ ElementPtr  ChosenPivot, pOtherInRow, pOtherInCol;
+ RealNumber  Magnitude, LargestInCol, LargestOffDiagonal;
+-RealNumber  FindBiggestInColExclude();
+ 
+ /* Begin `QuicklySearchDiagonal'. */
+     ChosenPivot = NULL;
+@@ -1601,7 +1599,6 @@ register  ElementPtr  pDiag;
+ int  NumberOfTies = 0, Size = Matrix->Size;
+ ElementPtr  ChosenPivot;
+ RealNumber  Magnitude, Ratio, RatioOfAccepted = 0.0, LargestInCol;
+-RealNumber  FindBiggestInColExclude();
+ 
+ /* Begin `SearchDiagonal'. */
+     ChosenPivot = NULL;
diff --git a/pkgs/by-name/li/libagar/package.nix b/pkgs/by-name/li/libagar/package.nix
index 0335ab5a37a1..b9d5f912180f 100644
--- a/pkgs/by-name/li/libagar/package.nix
+++ b/pkgs/by-name/li/libagar/package.nix
@@ -29,6 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "001wcqk5z67qg0raw9zlwmv62drxiwqykvsbk10q2mrc6knjsd42";
   };
 
+  patches = [
+    ./fix-conflicting-types.patch
+  ];
+
   preConfigure = ''
     substituteInPlace configure.in \
       --replace '_BSD_SOURCE' '_DEFAULT_SOURCE'
