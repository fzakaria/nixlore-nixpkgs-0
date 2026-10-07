From: =?utf-8?q?Zlatko_=C4=8Caji=C4=87?= <zlatkoc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oasdiff: init at 1.33.0
Date: Wed, 07 Oct 2026 09:22:24 +0000
Message-ID: <571231.patch.8f576ce2f1d2@nixpkgs.nixlore.dev>
In-Reply-To: <571231@nixpkgs.nixlore.dev>
References: <571231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571231/commits/8f576ce2f1d2344d90746f30a09380d303e608fc
X-GitHub-Login: zlatkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oa/oasdiff/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/oa/oasdiff/package.nix

diff --git a/pkgs/by-name/oa/oasdiff/package.nix b/pkgs/by-name/oa/oasdiff/package.nix
new file mode 100644
index 000000000000..a00b903db7c1
--- /dev/null
+++ b/pkgs/by-name/oa/oasdiff/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "oasdiff";
+  version = "1.33.0";
+
+  src = fetchFromGitHub {
+    owner = "oasdiff";
+    repo = "oasdiff";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tCRk5lgZFTpGlI6w0gniaorRnJMYi/g7wcYBcMIfks0=";
+  };
+
+  vendorHash = "sha256-OEZgmxEQ8OKVkfk0009+2HdoKXyImI/1VnLi6P0EkEQ=";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/oasdiff/oasdiff/build.Version=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Compare OpenAPI specs and detect breaking changes";
+    homepage = "https://www.oasdiff.com";
+    changelog = "https://github.com/oasdiff/oasdiff/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ zlatkoc ];
+    mainProgram = "oasdiff";
+  };
+})
