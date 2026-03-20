From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddhx: init at 0.9.1
Date: Fri, 20 Mar 2026 00:08:37 +0000
Message-ID: <501467.patch.fb242bc92b95@nixpkgs.nixlore.dev>
In-Reply-To: <501467@nixpkgs.nixlore.dev>
References: <501467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501467/commits/fb242bc92b95ae67ae5d130eb6e3f6cfbf1b7a0b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 39c57f5a0c7c4e5d0fd3acc693c96c8289991cf9)
---
 pkgs/by-name/dd/ddhx/dub-lock.json |  3 +++
 pkgs/by-name/dd/ddhx/package.nix   | 35 ++++++++++++++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/dd/ddhx/dub-lock.json
 create mode 100644 pkgs/by-name/dd/ddhx/package.nix

diff --git a/pkgs/by-name/dd/ddhx/dub-lock.json b/pkgs/by-name/dd/ddhx/dub-lock.json
new file mode 100644
index 000000000000..18a1e415e562
--- /dev/null
+++ b/pkgs/by-name/dd/ddhx/dub-lock.json
@@ -0,0 +1,3 @@
+{
+  "dependencies": {}
+}
diff --git a/pkgs/by-name/dd/ddhx/package.nix b/pkgs/by-name/dd/ddhx/package.nix
new file mode 100644
index 000000000000..fbc156530902
--- /dev/null
+++ b/pkgs/by-name/dd/ddhx/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildDubPackage,
+  fetchFromGitHub,
+}:
+buildDubPackage (finalAttrs: {
+  pname = "ddhx";
+  version = "0.9.1";
+
+  src = fetchFromGitHub {
+    owner = "dd86k";
+    repo = "ddhx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AFhxrYncqVnHfro4sUgCT1ZBeL3CUwcwhnGXVuFQ9ak=";
+  };
+
+  dubLock = ./dub-lock.json;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 ddhx -t $out/bin
+    runHook postInstall
+  '';
+
+  doCheck = true;
+
+  meta = {
+    description = "Console text-mode hex editor, inspired by GNU nano and vim";
+    homepage = "https://github.com/dd86k/ddhx";
+    changelog = "https://github.com/dd86k/ddhx/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ryand56 ];
+    platforms = lib.platforms.unix;
+  };
+})
