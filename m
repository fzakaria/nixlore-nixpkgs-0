From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] devbox: migrate to by-name
Date: Wed, 28 Jan 2026 16:01:02 +0000
Message-ID: <484768.patch.b60b7185e424@nixpkgs.nixlore.dev>
In-Reply-To: <484768@nixpkgs.nixlore.dev>
References: <484768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484768/commits/b60b7185e4243aa49333af61eaeee45419ca050a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devbox/package.nix        | 50 +++++++++++++++++++++++
 pkgs/development/tools/devbox/default.nix | 50 -----------------------
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 50 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/de/devbox/package.nix
 delete mode 100644 pkgs/development/tools/devbox/default.nix

diff --git a/pkgs/by-name/de/devbox/package.nix b/pkgs/by-name/de/devbox/package.nix
new file mode 100644
index 000000000000..b933646dcb14
--- /dev/null
+++ b/pkgs/by-name/de/devbox/package.nix
@@ -0,0 +1,50 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+  stdenv,
+}:
+buildGoModule (finalAttrs: {
+  pname = "devbox";
+  version = "0.16.0";
+
+  src = fetchFromGitHub {
+    owner = "jetify-com";
+    repo = "devbox";
+    tag = finalAttrs.version;
+    hash = "sha256-+OsFKBtc4UkkI37YJM9uKIJZC1+KkuDJJKjipRzyF7k=";
+  };
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X go.jetify.com/devbox/internal/build.Version=${finalAttrs.version}"
+  ];
+
+  subPackages = [ "cmd/devbox" ];
+
+  # integration tests want file system access
+  doCheck = false;
+
+  vendorHash = "sha256-0lDPK9InxoQzndmQvhKCYvqEt2NL2A+rt3sGg+o1HTY=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd devbox \
+      --bash <($out/bin/devbox completion bash) \
+      --fish <($out/bin/devbox completion fish) \
+      --zsh <($out/bin/devbox completion zsh)
+  '';
+
+  meta = {
+    description = "Instant, easy, predictable shells and containers";
+    homepage = "https://www.jetify.com/devbox";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      lagoja
+      madeddie
+    ];
+  };
+})
diff --git a/pkgs/development/tools/devbox/default.nix b/pkgs/development/tools/devbox/default.nix
deleted file mode 100644
index b933646dcb14..000000000000
--- a/pkgs/development/tools/devbox/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  lib,
-  stdenv,
-}:
-buildGoModule (finalAttrs: {
-  pname = "devbox";
-  version = "0.16.0";
-
-  src = fetchFromGitHub {
-    owner = "jetify-com";
-    repo = "devbox";
-    tag = finalAttrs.version;
-    hash = "sha256-+OsFKBtc4UkkI37YJM9uKIJZC1+KkuDJJKjipRzyF7k=";
-  };
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X go.jetify.com/devbox/internal/build.Version=${finalAttrs.version}"
-  ];
-
-  subPackages = [ "cmd/devbox" ];
-
-  # integration tests want file system access
-  doCheck = false;
-
-  vendorHash = "sha256-0lDPK9InxoQzndmQvhKCYvqEt2NL2A+rt3sGg+o1HTY=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd devbox \
-      --bash <($out/bin/devbox completion bash) \
-      --fish <($out/bin/devbox completion fish) \
-      --zsh <($out/bin/devbox completion zsh)
-  '';
-
-  meta = {
-    description = "Instant, easy, predictable shells and containers";
-    homepage = "https://www.jetify.com/devbox";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      lagoja
-      madeddie
-    ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9367873dca2..399ff44754ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5963,8 +5963,6 @@ with pkgs;
 
   dbt = with python3Packages; toPythonApplication dbt-core;
 
-  devbox = callPackage ../development/tools/devbox { buildGoModule = buildGo124Module; };
-
   libcxx = llvmPackages.libcxx;
 
   libgcc = stdenv.cc.cc.libgcc or null;
