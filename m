From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kubeval-schema: migrate to by-name
Date: Mon, 25 May 2026 14:46:26 +0000
Message-ID: <524046.patch.21939014dccc@nixpkgs.nixlore.dev>
In-Reply-To: <524046@nixpkgs.nixlore.dev>
References: <524046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524046/commits/21939014dccc37c8d32f09bf7fef4f43188eb1fb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kubeval/schema.nix        | 16 ----------------
 pkgs/by-name/ku/kubeval-schema/package.nix       | 16 ++++++++++++++++
 pkgs/top-level/all-packages.nix                  |  2 --
 3 files changed, 16 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/kubeval/schema.nix
 create mode 100644 pkgs/by-name/ku/kubeval-schema/package.nix

diff --git a/pkgs/applications/networking/cluster/kubeval/schema.nix b/pkgs/applications/networking/cluster/kubeval/schema.nix
deleted file mode 100644
index 85e255a423f9..000000000000
--- a/pkgs/applications/networking/cluster/kubeval/schema.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ fetchFromGitHub }:
-# To cache schema as a package so network calls are not
-# necessary at runtime, allowing use in package builds you can use the following:
-
-#   KUBEVAL_SCHEMA_LOCATION="file:///${kubeval-schema}";
-(fetchFromGitHub {
-  name = "kubeval-schema";
-  owner = "instrumenta";
-  repo = "kubernetes-json-schema";
-  rev = "6a498a60dc68c5f6a1cc248f94b5cd1e7241d699";
-  sha256 = "1y9m2ma3n4h7sf2lg788vjw6pkfyi0fa7gzc870faqv326n6x2jr";
-})
-// {
-  # the schema is huge (> 7GB), we don't get any benefit from building int on hydra
-  meta.hydraPlatforms = [ ];
-}
diff --git a/pkgs/by-name/ku/kubeval-schema/package.nix b/pkgs/by-name/ku/kubeval-schema/package.nix
new file mode 100644
index 000000000000..85e255a423f9
--- /dev/null
+++ b/pkgs/by-name/ku/kubeval-schema/package.nix
@@ -0,0 +1,16 @@
+{ fetchFromGitHub }:
+# To cache schema as a package so network calls are not
+# necessary at runtime, allowing use in package builds you can use the following:
+
+#   KUBEVAL_SCHEMA_LOCATION="file:///${kubeval-schema}";
+(fetchFromGitHub {
+  name = "kubeval-schema";
+  owner = "instrumenta";
+  repo = "kubernetes-json-schema";
+  rev = "6a498a60dc68c5f6a1cc248f94b5cd1e7241d699";
+  sha256 = "1y9m2ma3n4h7sf2lg788vjw6pkfyi0fa7gzc870faqv326n6x2jr";
+})
+// {
+  # the schema is huge (> 7GB), we don't get any benefit from building int on hydra
+  meta.hydraPlatforms = [ ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 40a7918d215f..d7a41175eee7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9532,8 +9532,6 @@ with pkgs;
 
   kubeval = callPackage ../applications/networking/cluster/kubeval { };
 
-  kubeval-schema = callPackage ../applications/networking/cluster/kubeval/schema.nix { };
-
   kubectl-convert = kubectl.convert;
 
   kubectl-view-allocations =
