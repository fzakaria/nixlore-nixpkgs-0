From: "jiamingc" <jiamingc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] curlconverter: init at 4.12.0
Date: Thu, 26 Mar 2026 20:44:21 +0000
Message-ID: <503847.patch.b94db73b5525@nixpkgs.nixlore.dev>
In-Reply-To: <503847@nixpkgs.nixlore.dev>
References: <503847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503847/commits/b94db73b55258bf90d2c364b14060f256a0a7c1a
X-GitHub-Login: jiamingc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curlconverter/package.nix | 31 +++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/cu/curlconverter/package.nix

diff --git a/pkgs/by-name/cu/curlconverter/package.nix b/pkgs/by-name/cu/curlconverter/package.nix
new file mode 100644
index 000000000000..776502e846d9
--- /dev/null
+++ b/pkgs/by-name/cu/curlconverter/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+buildNpmPackage (final: {
+  pname = "curlconverter";
+  version = "4.12.0";
+
+  src = fetchFromGitHub {
+    owner = "curlconverter";
+    repo = "curlconverter";
+    tag = "v${final.version}";
+    hash = "sha256-eJ8D5HkYSkWqQt/4UTv6/X6coLwcODde6xGEPQXgJRo=";
+  };
+
+  npmDepsHash = "sha256-UIbMvw8hkZxtSGInV2+Fjm4DZahrdGtSxi0Unhb5lh8=";
+
+  # Prevent the dependency tree-sitter-cli from running its install script, which has an impure network request: https://github.com/tree-sitter/tree-sitter/blob/fd77bda97a0ca05d124590833312e4103f985543/crates/cli/npm/install.js#L63
+  npmFlags = [ "--ignore-scripts" ];
+
+  npmBuildScript = "compile";
+
+  meta = {
+    description = "Convert curl commands to Python, JavaScript and more";
+    homepage = "https://curlconverter.com/";
+    license = lib.licenses.mit;
+    mainProgram = "curlconverter";
+    maintainers = with lib.maintainers; [ jiamingc ];
+  };
+})
