From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trufflehog: 3.89.2 -> 3.90.1
Date: Wed, 23 Jul 2025 18:45:09 +0000
Message-ID: <427834.patch.04db817de80d@nixpkgs.nixlore.dev>
In-Reply-To: <427834@nixpkgs.nixlore.dev>
References: <427834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427834/commits/04db817de80d6d5d3293c4a3451e2ba57f003ebf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- migrate to pkgs/by-name
---
 pkgs/by-name/tr/trufflehog/package.nix     | 58 ++++++++++++++++++++++
 pkgs/tools/security/trufflehog/default.nix | 57 ---------------------
 pkgs/top-level/all-packages.nix            |  4 --
 3 files changed, 58 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/tr/trufflehog/package.nix
 delete mode 100644 pkgs/tools/security/trufflehog/default.nix

diff --git a/pkgs/by-name/tr/trufflehog/package.nix b/pkgs/by-name/tr/trufflehog/package.nix
new file mode 100644
index 000000000000..94b5131cc99e
--- /dev/null
+++ b/pkgs/by-name/tr/trufflehog/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  versionCheckHook,
+  makeWrapper,
+}:
+
+buildGoModule rec {
+  pname = "trufflehog";
+  version = "3.90.1";
+
+  src = fetchFromGitHub {
+    owner = "trufflesecurity";
+    repo = "trufflehog";
+    tag = "v${version}";
+    hash = "sha256-SuNsuO7IKtKbAPnYZqJ5OQ8BaWvDN5XtdX8Amgt51fY=";
+  };
+
+  vendorHash = "sha256-haJgpR7xJOoiFfyYnaHpL6w9IcJnpODYN6hZxFXOHr0=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  proxyVendor = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/trufflesecurity/trufflehog/v3/pkg/version.BuildVersion=${version}"
+  ];
+
+  # Test cases run git clone and require network access
+  doCheck = false;
+
+  postInstall = ''
+    rm $out/bin/{generate,snifftest}
+
+    wrapProgram $out/bin/trufflehog --add-flags --no-update
+  '';
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = "--version";
+
+  meta = with lib; {
+    description = "Find credentials all over the place";
+    homepage = "https://github.com/trufflesecurity/trufflehog";
+    changelog = "https://github.com/trufflesecurity/trufflehog/releases/tag/v${version}";
+    license = with licenses; [ agpl3Only ];
+    maintainers = with maintainers; [
+      fab
+      sarcasticadmin
+    ];
+    mainProgram = "trufflehog";
+  };
+}
diff --git a/pkgs/tools/security/trufflehog/default.nix b/pkgs/tools/security/trufflehog/default.nix
deleted file mode 100644
index b90941a385e1..000000000000
--- a/pkgs/tools/security/trufflehog/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildGoModule,
-  versionCheckHook,
-  makeWrapper,
-}:
-
-buildGoModule rec {
-  pname = "trufflehog";
-  version = "3.89.2";
-
-  src = fetchFromGitHub {
-    owner = "trufflesecurity";
-    repo = "trufflehog";
-    tag = "v${version}";
-    hash = "sha256-l697tyS3ydWIMGK2igbypj0O0zw0dqYGWk51VY8P4T8=";
-  };
-
-  vendorHash = "sha256-yq/wuq67LOIZLV84BQ3hGYsQVFpfLEM2rLW5noj5uqc=";
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  proxyVendor = true;
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X=github.com/trufflesecurity/trufflehog/v3/pkg/version.BuildVersion=${version}"
-  ];
-
-  # Test cases run git clone and require network access
-  doCheck = false;
-
-  postInstall = ''
-    rm $out/bin/{generate,snifftest}
-
-    wrapProgram $out/bin/trufflehog --add-flags --no-update
-  '';
-
-  doInstallCheck = true;
-
-  versionCheckProgramArg = "--version";
-
-  meta = with lib; {
-    description = "Find credentials all over the place";
-    homepage = "https://github.com/trufflesecurity/trufflehog";
-    changelog = "https://github.com/trufflesecurity/trufflehog/releases/tag/v${version}";
-    license = with licenses; [ agpl3Only ];
-    maintainers = with maintainers; [
-      fab
-      sarcasticadmin
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26699f4cb880..fd59bca2f3b6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16306,10 +16306,6 @@ with pkgs;
 
   terraform-landscape = callPackage ../applications/networking/cluster/terraform-landscape { };
 
-  trufflehog = callPackage ../tools/security/trufflehog {
-    buildGoModule = buildGo123Module;
-  };
-
   unityhub = callPackage ../development/tools/unityhub { };
 
   vaultenv = haskell.lib.justStaticExecutables haskellPackages.vaultenv;
