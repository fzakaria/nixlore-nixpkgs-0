From: "Xinyang Li" <lixinyang411@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ieda: fix build with gcc15
Date: Mon, 15 Dec 2025 23:43:42 +0000
Message-ID: <471188.patch.ce7ee58e9b8d@nixpkgs.nixlore.dev>
In-Reply-To: <471188@nixpkgs.nixlore.dev>
References: <471188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471188/commits/ce7ee58e9b8d8b1ff35e4fde82bba26dba7f4a48
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ie/ieda/fix-gcc15-build.patch | 20 ++++++++++++++++++++
 pkgs/by-name/ie/ieda/package.nix           |  1 +
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/ie/ieda/fix-gcc15-build.patch

diff --git a/pkgs/by-name/ie/ieda/fix-gcc15-build.patch b/pkgs/by-name/ie/ieda/fix-gcc15-build.patch
new file mode 100644
index 000000000000..b36960d2ed41
--- /dev/null
+++ b/pkgs/by-name/ie/ieda/fix-gcc15-build.patch
@@ -0,0 +1,20 @@
+diff --git a/src/third_party/salt/base/rsa.h b/src/third_party/salt/base/rsa.h
+index 172829fa7..41dd6222b 100644
+--- a/src/third_party/salt/base/rsa.h
++++ b/src/third_party/salt/base/rsa.h
+@@ -37,7 +37,7 @@ class InnerNode
+ class CompInnerNode
+ {
+  public:
+-  bool operator()(const InnerNode* a, const InnerNode* b)
++  bool operator()(const InnerNode* a, const InnerNode* b) const
+   {
+     return a->dist > b->dist ||  // prefer fathest one
+            (a->dist == b->dist
+@@ -88,4 +88,4 @@ class RsaBuilder : public RSABase
+   void PrintOuterNodes();
+ };
+ 
+-}  // namespace salt
+\ No newline at end of file
++}  // namespace salt
diff --git a/pkgs/by-name/ie/ieda/package.nix b/pkgs/by-name/ie/ieda/package.nix
index f7f59661d9af..7090e4f4eb28 100644
--- a/pkgs/by-name/ie/ieda/package.nix
+++ b/pkgs/by-name/ie/ieda/package.nix
@@ -51,6 +51,7 @@ let
       # Fix CMake version requirement to support newer CMake versions,
       # Should be removed once upstream fixed it.
       ./fix-cmake-require.patch
+      ./fix-gcc15-build.patch
     ];
 
     dontBuild = true;
