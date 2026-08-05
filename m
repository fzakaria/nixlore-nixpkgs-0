From: "Joe Lothan" <joe@tinfoil.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tinfoil-proxy: init at 0.1.9
Date: Wed, 05 Aug 2026 19:20:52 +0000
Message-ID: <549641.patch.d9a116eaab10@nixpkgs.nixlore.dev>
In-Reply-To: <549641@nixpkgs.nixlore.dev>
References: <549641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549641/commits/d9a116eaab1002fb24cc58f8a9f75b98fe662501
X-GitHub-Login: lothan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinfoil-proxy/package.nix | 30 +++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ti/tinfoil-proxy/package.nix

diff --git a/pkgs/by-name/ti/tinfoil-proxy/package.nix b/pkgs/by-name/ti/tinfoil-proxy/package.nix
new file mode 100644
index 000000000000..7b1bf4ffdbc8
--- /dev/null
+++ b/pkgs/by-name/ti/tinfoil-proxy/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+buildGoModule (finalAttrs: {
+  pname = "tinfoil-proxy";
+  version = "0.1.9";
+
+  src = fetchFromGitHub {
+    owner = "tinfoilsh";
+    repo = "tinfoil-proxy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rlAEWdxgpGNDAb1nm32bdFvb9FfK4CSVyO/yyZKvmEo=";
+  };
+
+  vendorHash = "sha256-zv7OQEWxiJXWOwkEoiMgLoj1T4x9X9i6njPxK8EVpbg=";
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Local proxy that secures connections to Tinfoil enclaves";
+    homepage = "https://github.com/tinfoilsh/tinfoil-proxy";
+    changelog = "https://github.com/tinfoilsh/tinfoil-proxy/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.lothan ];
+    mainProgram = "tinfoil-proxy";
+    platforms = lib.platforms.unix;
+  };
+})
