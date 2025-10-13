From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddhx: init at 0.9.1
Date: Mon, 13 Oct 2025 11:15:38 +0000
Message-ID: <451641.patch.39c57f5a0c7c@nixpkgs.nixlore.dev>
In-Reply-To: <451641@nixpkgs.nixlore.dev>
References: <451641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451641/commits/39c57f5a0c7c4e5d0fd3acc693c96c8289991cf9
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
