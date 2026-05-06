From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.faiss-cpu: init 1.14.1
Date: Wed, 06 May 2026 22:24:52 +0000
Message-ID: <517463.patch.4d8e4f2054ae@nixpkgs.nixlore.dev>
In-Reply-To: <517463@nixpkgs.nixlore.dev>
References: <517463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517463/commits/4d8e4f2054ae2dd3246c588dabb4b3d501476804
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/faiss-cpu/default.nix            | 13 +++++++++++++
 pkgs/top-level/python-packages.nix                  | 10 ++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/faiss-cpu/default.nix

diff --git a/pkgs/development/python-modules/faiss-cpu/default.nix b/pkgs/development/python-modules/faiss-cpu/default.nix
new file mode 100644
index 000000000000..d74e20249a4d
--- /dev/null
+++ b/pkgs/development/python-modules/faiss-cpu/default.nix
@@ -0,0 +1,13 @@
+{
+  mkPythonMetaPackage,
+  faiss,
+}:
+
+mkPythonMetaPackage {
+  pname = "faiss-cpu";
+  inherit (faiss) version;
+  dependencies = [ faiss ];
+  meta = {
+    inherit (faiss.meta) description homepage;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e8558e3a9521..cb951989c91b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5337,6 +5337,16 @@ self: super: with self; {
     };
   };
 
+  faiss-cpu = callPackage ../development/python-modules/faiss-cpu {
+    faiss = self.faiss.override {
+      faiss-build = pkgs.faiss.override {
+        pythonSupport = true;
+        python3Packages = self;
+        cudaSupport = false;
+      };
+    };
+  };
+
   fake-useragent = callPackage ../development/python-modules/fake-useragent { };
 
   faker = callPackage ../development/python-modules/faker { };
