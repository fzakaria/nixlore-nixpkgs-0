From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rocksdb_11_8: init at 11.8.1
Date: Fri, 13 Nov 2026 00:30:21 +0000
Message-ID: <587443.patch.543957414eef@nixpkgs.nixlore.dev>
In-Reply-To: <587443@nixpkgs.nixlore.dev>
References: <587443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587443/commits/543957414eef6ee1e6650485a2d3a52f54ce36b1
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rocksdb_11_8/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/ro/rocksdb_11_8/package.nix

diff --git a/pkgs/by-name/ro/rocksdb_11_8/package.nix b/pkgs/by-name/ro/rocksdb_11_8/package.nix
new file mode 100644
index 000000000000..6cff395ea599
--- /dev/null
+++ b/pkgs/by-name/ro/rocksdb_11_8/package.nix
@@ -0,0 +1,16 @@
+{
+  rocksdb,
+  fetchFromGitHub,
+  ...
+}@args:
+
+(rocksdb.override (builtins.removeAttrs args [ "rocksdb" ])).overrideAttrs rec {
+  pname = "rocksdb";
+  version = "11.8.1";
+  src = fetchFromGitHub {
+    owner = "meta";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-zjOo0H8/qA879Lcw5wHp2BZzOhl+/wYluxKD9RCfQ+0=";
+  };
+}
