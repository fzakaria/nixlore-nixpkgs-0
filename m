From: "Niklas Ravnsborg" <niklasravnsborg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pulumi: add `pulumi-bun` package
Date: Tue, 05 May 2026 12:53:03 +0000
Message-ID: <516851.patch.77a01c11c378@nixpkgs.nixlore.dev>
In-Reply-To: <516851@nixpkgs.nixlore.dev>
References: <516851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516851/commits/77a01c11c378daf1a2eb721b624c997ef96eff84
X-GitHub-Login: niklasravnsborg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pu/pulumi/plugins/pulumi-bun/package.nix  | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-bun/package.nix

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
