From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] git-credential-gopass: move to by-name
Date: Sun, 14 Dec 2025 02:56:16 +0000
Message-ID: <470593.patch.6420de020424@nixpkgs.nixlore.dev>
In-Reply-To: <470593@nixpkgs.nixlore.dev>
References: <470593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470593/commits/6420de02042485a2da6c1932dbe547cc189cd4e9
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gi/git-credential-gopass/package.nix      | 61 +++++++++++++++++++
 pkgs/tools/security/gopass/git-credential.nix | 61 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 61 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/gi/git-credential-gopass/package.nix
 delete mode 100644 pkgs/tools/security/gopass/git-credential.nix

diff --git a/pkgs/by-name/gi/git-credential-gopass/package.nix b/pkgs/by-name/gi/git-credential-gopass/package.nix
new file mode 100644
index 000000000000..c5b2ad2852db
--- /dev/null
+++ b/pkgs/by-name/gi/git-credential-gopass/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+  writableTmpDirAsHomeHook,
+  gopass,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "git-credential-gopass";
+  version = "1.16.1";
+
+  src = fetchFromGitHub {
+    owner = "gopasspw";
+    repo = "git-credential-gopass";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IEur3Sw2zRYJxlwAhgpb2OnBt+FcC+OdeT7M/LzJwoY=";
+  };
+
+  vendorHash = "sha256-mtJIm7dH3jP7p0R0KxN0Yf7mi9rkJ73u8biy2Ygvk3k=";
+
+  subPackages = [ "." ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    writableTmpDirAsHomeHook
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+    "-X main.commit=${finalAttrs.src.rev}"
+  ];
+
+  postFixup = ''
+    wrapProgram $out/bin/git-credential-gopass \
+      --prefix PATH : "${gopass.wrapperPath}"
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    gopass
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  preVersionCheck = ''
+    gopass setup --name "user" --email "user@localhost"
+  '';
+
+  meta = {
+    description = "Manage git credentials using gopass";
+    homepage = "https://github.com/gopasspw/git-credential-gopass";
+    changelog = "https://github.com/gopasspw/git-credential-gopass/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ benneti ];
+    mainProgram = "git-credential-gopass";
+  };
+})
diff --git a/pkgs/tools/security/gopass/git-credential.nix b/pkgs/tools/security/gopass/git-credential.nix
deleted file mode 100644
index c5b2ad2852db..000000000000
--- a/pkgs/tools/security/gopass/git-credential.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  makeWrapper,
-  writableTmpDirAsHomeHook,
-  gopass,
-  versionCheckHook,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "git-credential-gopass";
-  version = "1.16.1";
-
-  src = fetchFromGitHub {
-    owner = "gopasspw";
-    repo = "git-credential-gopass";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-IEur3Sw2zRYJxlwAhgpb2OnBt+FcC+OdeT7M/LzJwoY=";
-  };
-
-  vendorHash = "sha256-mtJIm7dH3jP7p0R0KxN0Yf7mi9rkJ73u8biy2Ygvk3k=";
-
-  subPackages = [ "." ];
-
-  nativeBuildInputs = [
-    makeWrapper
-    writableTmpDirAsHomeHook
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=${finalAttrs.version}"
-    "-X main.commit=${finalAttrs.src.rev}"
-  ];
-
-  postFixup = ''
-    wrapProgram $out/bin/git-credential-gopass \
-      --prefix PATH : "${gopass.wrapperPath}"
-  '';
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [
-    versionCheckHook
-    gopass
-  ];
-  versionCheckKeepEnvironment = [ "HOME" ];
-  preVersionCheck = ''
-    gopass setup --name "user" --email "user@localhost"
-  '';
-
-  meta = {
-    description = "Manage git credentials using gopass";
-    homepage = "https://github.com/gopasspw/git-credential-gopass";
-    changelog = "https://github.com/gopasspw/git-credential-gopass/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ benneti ];
-    mainProgram = "git-credential-gopass";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 278617b29e5a..dc9b46c7e8d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1645,8 +1645,6 @@ with pkgs;
 
   passExtensions = recurseIntoAttrs pass.extensions;
 
-  git-credential-gopass = callPackage ../tools/security/gopass/git-credential.nix { };
-
   kerf = kerf_1; # kerf2 is WIP
   kerf_1 = callPackage ../development/interpreters/kerf {
     stdenv = clangStdenv;
