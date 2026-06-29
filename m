From: "Niklas Ravnsborg" <niklasravnsborg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] pulumiPackages.pulumi-bun: init at 3.248.0
Date: Mon, 29 Jun 2026 15:13:07 +0000
Message-ID: <536699.patch.fabe4a9ad0e2@nixpkgs.nixlore.dev>
In-Reply-To: <536699@nixpkgs.nixlore.dev>
References: <536699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536699/commits/fabe4a9ad0e26295f32a42a99a79ac0784d29b73
X-GitHub-Login: untio11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulumi/package.nix            | 11 ++++-
 .../pu/pulumi/plugins/pulumi-bun/package.nix  | 46 +++++++++++++++++++
 2 files changed, 56 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-bun/package.nix

diff --git a/pkgs/by-name/pu/pulumi/package.nix b/pkgs/by-name/pu/pulumi/package.nix
index 115df75a1eff..35039e36b66d 100644
--- a/pkgs/by-name/pu/pulumi/package.nix
+++ b/pkgs/by-name/pu/pulumi/package.nix
@@ -182,6 +182,10 @@ buildGoModule (finalAttrs: {
     withPackages = callPackage ./with-packages.nix { };
     updateScript = _experimental-update-script-combinators.sequence [
       (nix-update-script { })
+      (nix-update-script {
+        attrPath = "pulumiPackages.pulumi-bun";
+        extraArgs = [ "--version=skip" ];
+      })
       (nix-update-script {
         attrPath = "pulumiPackages.pulumi-go";
         extraArgs = [ "--version=skip" ];
@@ -203,7 +207,12 @@ buildGoModule (finalAttrs: {
       };
 
       # Test building packages that reuse our version and src.
-      inherit (pulumiPackages) pulumi-go pulumi-nodejs pulumi-python;
+      inherit (pulumiPackages)
+        pulumi-bun
+        pulumi-go
+        pulumi-nodejs
+        pulumi-python
+        ;
       pythonPackage = python3Packages.pulumi;
       pythonPackageProtobuf5 =
         (python3Packages.overrideScope (
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-bun/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-bun/package.nix
new file mode 100644
index 000000000000..413b478a78cb
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-bun/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  symlinkJoin,
+  pulumi,
+  pulumi-nodejs,
+}:
+let
+  unwrapped = buildGoModule (finalAttrs: {
+    pname = "pulumi-bun-unwrapped";
+    inherit (pulumi) version src;
+
+    sourceRoot = "${finalAttrs.src.name}/sdk/nodejs/cmd/pulumi-language-bun";
+
+    vendorHash = null;
+
+    ldflags = [
+      "-s"
+      "-w"
+      "-X=github.com/pulumi/pulumi/sdk/v3/go/common/version.Version=${finalAttrs.version}"
+    ];
+  });
+in
+symlinkJoin (finalAttrs: {
+  pname = "pulumi-bun";
+  inherit (pulumi) version;
+
+  paths = [
+    unwrapped
+    pulumi-nodejs
+  ];
+
+  passthru = {
+    inherit unwrapped;
+  };
+
+  meta = {
+    homepage = "https://www.pulumi.com/docs/iac/languages-sdks/javascript/";
+    description = "Language host for Pulumi programs written in TypeScript & JavaScript (Bun)";
+    license = lib.licenses.asl20;
+    mainProgram = "pulumi-language-bun";
+    maintainers = with lib.maintainers; [
+      niklasravnsborg
+    ];
+  };
+})
