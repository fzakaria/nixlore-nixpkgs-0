From: "wormt" <209373679+wormt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pulumi-java: init at 1.36.2
Date: Wed, 26 Aug 2026 07:04:35 +0000
Message-ID: <556656.patch.984219c52788@nixpkgs.nixlore.dev>
In-Reply-To: <556656@nixpkgs.nixlore.dev>
References: <556656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556656/commits/984219c52788ef8e02aca1460fcf36ee7549c7e6
X-GitHub-Login: wormt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ross George <mrrosspgeorge@gmail.com>
---
 .../pu/pulumi/plugins/pulumi-java/package.nix | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix

diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix
new file mode 100644
index 000000000000..cefe295b2d33
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule (finalAttrs: {
+  pname = "pulumi-java";
+  version = "1.36.2";
+
+  src = fetchFromGitHub {
+    owner = "pulumi";
+    repo = "pulumi-java";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-y7gaZerDYfD+t2xMK3Iw9q8v3MRdIZMt2/KEnpEj/l8=";
+    fetchSubmodules = true;
+  };
+
+  __structuredAttrs = true;
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  checkFlags = [
+    "-skip=^${
+      lib.concatStringsSep "$|^" [
+        "TestLanguage"
+        "TestLanguagePublished"
+        "TestLanguageLocal"
+        "TestLanguageExtraTypes"
+        "TestPluginsAndDependencies_vendored"
+        "TestPluginsAndDependencies_subdir"
+        "TestPluginsAndDependencies_moduleMode"
+      ]
+    }$"
+  ];
+
+  sourceRoot = "source";
+  vendorHash = "sha256-gq1+k5KyziNUR0XTbEJJ5m0QDmMH4WNbA6At25a6DnM=";
+
+  subPackages = [ "pkg/cmd/pulumi-language-java" ];
+
+  meta = {
+    description = "Language host for Pulumi programs written in Java";
+    homepage = "https://github.com/pulumi/pulumi-java";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ wormt ];
+    mainProgram = "pulumi-language-java";
+    platforms = lib.platforms.all;
+  };
+})
