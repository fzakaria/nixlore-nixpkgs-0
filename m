From: "wormt" <209373679+wormt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulumi-azure-native: 2.13.0 -> 3.28.0
Date: Thu, 08 Oct 2026 04:24:14 +0000
Message-ID: <571604.patch.62e46317720a@nixpkgs.nixlore.dev>
In-Reply-To: <571604@nixpkgs.nixlore.dev>
References: <571604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571604/commits/62e46317720a722217e8368379006d2bd988c36c
X-GitHub-Login: wormt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix |  2 ++
 .../pulumi/plugins/pulumi-azure-native/package.nix | 14 +++++++++-----
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix b/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix
index 0060539afa92..09ef9279b507 100644
--- a/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix
+++ b/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix
@@ -128,6 +128,7 @@ in
   meta,
   fetchSubmodules ? false,
   pythonArgs ? { },
+  postPatch ? "",
   ...
 }@args:
 let
@@ -149,6 +150,7 @@ let
       vendorHash
       extraLdflags
       env
+      postPatch
       ;
 
     cmd = cmdGen;
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-azure-native/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-azure-native/package.nix
index a85f967b43d1..4a393f54afce 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-azure-native/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-azure-native/package.nix
@@ -5,22 +5,26 @@
 mkPulumiPackage rec {
   owner = "pulumi";
   repo = "pulumi-azure-native";
-  version = "2.13.0";
+  version = "3.28.0";
+  majorVersion = lib.versions.major version;
   rev = "v${version}";
-  hash = "sha256-YyJxACeXyY7hZkTbLXT/ASNWa1uv9h3cvPoItR183fU=";
-  vendorHash = "sha256-20wHbNE/fenxP9wgTSzAnx6b1UYlw4i1fi6SesTs0sc=";
+  hash = "sha256-RVs2BW1E+736/30019NIQrM16/rk9YHNdJji9EOocKI=";
+  vendorHash = "sha256-VmOwOM9LQFdNqFPQV9K19s87wLoDiwOTyvaALxaZG84=";
   cmdGen = "pulumi-gen-azure-native";
   cmdRes = "pulumi-resource-azure-native";
   extraLdflags = [
     "-X github.com/pulumi/${repo}/v2/provider/pkg/version.Version=${version}"
   ];
+  postPatch = ''
+    cp -v ../versions/v${majorVersion}.yaml pkg/versionLookup/default-versions.yaml
+  '';
   postConfigure = ''
     pushd ..
 
     chmod +w . provider/cmd/${cmdRes} sdk/
     chmod -R +w reports/ versions/
-    mkdir bin
-    ${cmdGen} schema ${version}
+    install -dm 0755 bin
+    ${cmdGen} schema
 
     cp bin/schema-full.json provider/cmd/${cmdRes}
     cp bin/metadata-compact.json provider/cmd/${cmdRes}
