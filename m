From: =?utf-8?q?Charles-=C3=89douard_Coste?= <charles-edouard@coste.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ast-metrics: init at 0.43.1
Date: Thu, 10 Sep 2026 21:33:44 +0000
Message-ID: <562000.patch.4731bf2fcc74@nixpkgs.nixlore.dev>
In-Reply-To: <562000@nixpkgs.nixlore.dev>
References: <562000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562000/commits/4731bf2fcc74f0666e31274a0108207794c37fc3
X-GitHub-Login: charlycoste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/ast-metrics/package.nix | 44 +++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/as/ast-metrics/package.nix

diff --git a/pkgs/by-name/as/ast-metrics/package.nix b/pkgs/by-name/as/ast-metrics/package.nix
new file mode 100644
index 000000000000..55ce43808050
--- /dev/null
+++ b/pkgs/by-name/as/ast-metrics/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+
+  pname = "ast-metrics";
+  version = "0.43.1";
+  vendorHash = "sha256-UPJAFe3Y+3nLKSMa0ZKm/o0PwhxsBmfI9OVPhWk8Cpw=";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ast-metrics";
+    repo = "ast-metrics";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kQg1JaNfI6V3kl6oStrxGBMFdGAGoPoR0I9Ba4olrSk=";
+  };
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  # needed to solve a problem with tree-sitter
+  proxyVendor = true;
+  subPackages = [ "./cmd/ast-metrics" ];
+
+  doInstallCheck = true;
+  versionCheckProgramArg = "v";
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Tool to measure complexity, coupling, architecture, bus factor and test quality for PHP, Go, Python, Rust, Java, C# and TypeScript";
+    homepage = "https://ast-metrics.dev/";
+    changelog = "https://github.com/ast-metrics/ast-metrics/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    mainProgram = "ast-metrics";
+    maintainers = with lib.maintainers; [ charly ];
+  };
+})
