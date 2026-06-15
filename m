From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sharefinder: init at 1.4.0
Date: Mon, 15 Jun 2026 22:43:40 +0000
Message-ID: <532115.patch.b1ea0117c692@nixpkgs.nixlore.dev>
In-Reply-To: <532115@nixpkgs.nixlore.dev>
References: <532115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532115/commits/b1ea0117c692b200c05ba3ef633d3f3516f76813
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Active network shares enumeration tool

https://github.com/vflame6/sharefinder
---
 pkgs/by-name/sh/sharefinder/package.nix | 43 +++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/sh/sharefinder/package.nix

diff --git a/pkgs/by-name/sh/sharefinder/package.nix b/pkgs/by-name/sh/sharefinder/package.nix
new file mode 100644
index 000000000000..a8246a941093
--- /dev/null
+++ b/pkgs/by-name/sh/sharefinder/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "sharefinder";
+  version = "1.4.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vflame6";
+    repo = "sharefinder";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-82hQPz05Xzvq5ggUht3GFaJ+3yEjES94mfZjQd5a+rA=";
+  };
+
+  vendorHash = "sha256-ABPq6WKYIjyCX5K8iU++6dszUW7s9Ld1Queb2hGdGzs=";
+
+  ldflags = [
+    "-s"
+    "-X=github.com/vflame6/sharefinder/cmd.VERSION=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Active network shares enumeration tool";
+    homepage = "https://github.com/vflame6/sharefinder";
+    changelog = "https://github.com/vflame6/sharefinder/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "sharefinder";
+  };
+})
