From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coan: fix build with gcc15
Date: Fri, 10 Apr 2026 13:23:23 +0000
Message-ID: <508613.patch.144b84be053e@nixpkgs.nixlore.dev>
In-Reply-To: <508613@nixpkgs.nixlore.dev>
References: <508613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508613/commits/144b84be053e40e6c018cb5381cabfcf06bff5fc
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coan/fix-path-operator-plus.diff | 11 +++++++++++
 pkgs/by-name/co/coan/package.nix                 |  2 ++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/co/coan/fix-path-operator-plus.diff

diff --git a/pkgs/by-name/co/coan/fix-path-operator-plus.diff b/pkgs/by-name/co/coan/fix-path-operator-plus.diff
new file mode 100644
index 000000000000..3649c8a89ce2
--- /dev/null
+++ b/pkgs/by-name/co/coan/fix-path-operator-plus.diff
@@ -0,0 +1,11 @@
+diff --git a/src/path.h b/src/path.h
+--- a/src/path.h
++++ b/src/path.h
+@@ -232,7 +232,7 @@
+ 	 */
+ 	path operator+(std::string const & str) const {
+ 		path p(*this);
+-		p.append(str);
++		p.push_back(str);
+ 		return p;
+ 	}
diff --git a/pkgs/by-name/co/coan/package.nix b/pkgs/by-name/co/coan/package.nix
index 15931280fce9..4d8f8720c94e 100644
--- a/pkgs/by-name/co/coan/package.nix
+++ b/pkgs/by-name/co/coan/package.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # fix compile error in configure.ac
     ./fix-big-endian-config-check.diff
+    # Fix GCC 15 build: path::operator+ calls a nonexistent append() member.
+    ./fix-path-operator-plus.diff
   ];
 
   nativeBuildInputs = [
