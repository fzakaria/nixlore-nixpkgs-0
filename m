From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supervisord: init at 0.7.6
Date: Fri, 11 Sep 2026 01:49:49 +0000
Message-ID: <562073.patch.e12e6c814738@nixpkgs.nixlore.dev>
In-Reply-To: <562073@nixpkgs.nixlore.dev>
References: <562073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562073/commits/e12e6c8147383881f84434469b80601e5940db75
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supervisord/package.nix | 41 +++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/su/supervisord/package.nix

diff --git a/pkgs/by-name/su/supervisord/package.nix b/pkgs/by-name/su/supervisord/package.nix
new file mode 100644
index 000000000000..28bf79c8ffb6
--- /dev/null
+++ b/pkgs/by-name/su/supervisord/package.nix
@@ -0,0 +1,41 @@
+{
+  buildGo127Module,
+  fetchFromGitHub,
+  lib,
+  versionCheckHook,
+}:
+buildGo127Module (finalAttrs: {
+  pname = "supervisord";
+  version = "0.7.6";
+
+  src = fetchFromGitHub {
+    owner = "ochinchina";
+    repo = "supervisord";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-l0cbkrX5Mj92IZCEeirySrvyUOvRWNJaC4W0EYBqWP0=";
+  };
+
+  __structuredAttrs = true;
+
+  proxyVendor = true;
+  vendorHash = "sha256-r1almxcbVR8J49+wtgiT/DE5HUkwUl3PFusAMnjsG3c=";
+
+  preBuild = "go mod tidy";
+  subPackages = [ "." ];
+
+  # Currently broken due to version mismatch
+  # <https://github.com/ochinchina/supervisord/issues/447>
+  doInstallCheck = false;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  meta = {
+    homepage = "https://github.com/ochinchina/supervisord";
+    description = "Process supervisor tool, rewritten from Python in Golang";
+    changelog = "https://github.com/ochinchina/supervisord/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    mainProgram = "supervisord";
+    maintainers = with lib.maintainers; [ EpicEric ];
+    platforms = lib.platforms.linux;
+  };
+})
