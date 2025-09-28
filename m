From: "Scott McKendry" <39483124+scottmckendry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cl-parse: init at 0.7.0
Date: Sun, 28 Sep 2025 19:45:48 +0000
Message-ID: <446984.patch.9c7d895221ca@nixpkgs.nixlore.dev>
In-Reply-To: <446984@nixpkgs.nixlore.dev>
References: <446984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446984/commits/9c7d895221cab4e7e61c773ef6d0bcaa5a58b7e1
X-GitHub-Login: scottmckendry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cl-parse/package.nix | 53 ++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/cl/cl-parse/package.nix

diff --git a/pkgs/by-name/cl/cl-parse/package.nix b/pkgs/by-name/cl/cl-parse/package.nix
new file mode 100644
index 000000000000..6c1debe9a557
--- /dev/null
+++ b/pkgs/by-name/cl/cl-parse/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  stdenv,
+  buildPackages,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "cl-parse";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "scottmckendry";
+    repo = "cl-parse";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SZcr8fBTlA0Ibmx/8vVf1jmNkRTPC5nRtM2mOoFF/rg=";
+  };
+
+  vendorHash = "sha256-/SL6FE1rX1xkJ6vpVJUms7HUnLNY6qq66jaYUbGWKsM=";
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  postInstall =
+    let
+      cl-parse =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          placeholder "out"
+        else
+          buildPackages.cl-parse;
+    in
+    ''
+      installShellCompletion --cmd cl-parse \
+        --bash <(${cl-parse}/bin/cl-parse completion bash) \
+        --fish <(${cl-parse}/bin/cl-parse completion fish) \
+        --zsh <(${cl-parse}/bin/cl-parse completion zsh)
+    '';
+
+  meta = {
+    description = "Parse and query changelog files as though they were structured data";
+    homepage = "https://github.com/scottmckendry/cl-parse";
+    changelog = "https://github.com/scottmckendry/cl-parse/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ scottmckendry ];
+    mainProgram = "cl-parse";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
