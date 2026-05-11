From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perseus: fix build with gcc15
Date: Mon, 11 May 2026 00:02:59 +0000
Message-ID: <518891.patch.e1df9ee652fb@nixpkgs.nixlore.dev>
In-Reply-To: <518891@nixpkgs.nixlore.dev>
References: <518891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518891/commits/e1df9ee652fb5d1186863ac21c7393b37fbc4cf0
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perseus/fix-gcc15.patch | 57 +++++++++++++++++++++++++
 pkgs/by-name/pe/perseus/package.nix     |  5 +++
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/pe/perseus/fix-gcc15.patch

diff --git a/pkgs/by-name/pe/perseus/fix-gcc15.patch b/pkgs/by-name/pe/perseus/fix-gcc15.patch
new file mode 100644
index 000000000000..58289cd6a062
--- /dev/null
+++ b/pkgs/by-name/pe/perseus/fix-gcc15.patch
@@ -0,0 +1,57 @@
+diff --git a/Cells/Point.h b/Cells/Point.h
+index b03113c..472372e 100644
+--- a/Cells/Point.h
++++ b/Cells/Point.h
+@@ -91,7 +91,7 @@ public:
+ template <typename PS>
+ struct ptcomp
+ {
+-	bool operator ()(Point<PS>* p, Point<PS>* q)
++	bool operator ()(Point<PS>* p, Point<PS>* q) const
+ 	{
+ 		if (p == q) return false;
+ 		if (p == NULL && q != NULL) return true;
+@@ -106,7 +106,7 @@ struct ptcomp
+ template <typename PS>
+ struct ptcomplex
+ {
+-	bool operator ()(Point<PS>* p, Point<PS>* q)
++	bool operator ()(Point<PS>* p, Point<PS>* q) const
+ 	{
+ 		if (p == q) return false;
+ 		if (p == NULL && q != NULL) return true;
+diff --git a/Complexes/CToplex.h b/Complexes/CToplex.h
+index bdd026f..732701e 100644
+--- a/Complexes/CToplex.h
++++ b/Complexes/CToplex.h
+@@ -24,7 +24,7 @@
+ // vector lexico comparison for map-making
+ struct addcomp
+ {
+-	bool operator () (vector<num>* v1, vector<num>* v2)
++	bool operator () (vector<num>* v1, vector<num>* v2) const
+ 	{
+ 		//cout<<" here "; cin.get();
+ 		if (v1 == v2) return false;
+diff --git a/Global/Combinatorics.h b/Global/Combinatorics.h
+index d751a04..d8cf6b2 100644
+--- a/Global/Combinatorics.h
++++ b/Global/Combinatorics.h
+@@ -18,7 +18,7 @@
+ // order nums increasingly
+ struct incnum
+ {
+-	bool operator() (num n1, num n2)
++	bool operator() (num n1, num n2) const
+ 	{
+ 		return (n1 < n2);
+ 	}
+@@ -28,7 +28,7 @@ struct incnum
+ // order nums decreasingly
+ struct decnum
+ {
+-	bool operator() (num n1, num n2)
++	bool operator() (num n1, num n2) const
+ 	{
+ 		return (n1 > n2);
+ 	}
diff --git a/pkgs/by-name/pe/perseus/package.nix b/pkgs/by-name/pe/perseus/package.nix
index 27bb58ec764e..08f7e562c039 100644
--- a/pkgs/by-name/pe/perseus/package.nix
+++ b/pkgs/by-name/pe/perseus/package.nix
@@ -18,6 +18,11 @@ stdenv.mkDerivation {
   };
 
   sourceRoot = ".";
+
+  patches = [
+    ./fix-gcc15.patch
+  ];
+
   env.NIX_CFLAGS_COMPILE = toString [ "-std=c++14" ];
   buildPhase = ''
     g++ Pers.cpp -O3 -fpermissive -o perseus
