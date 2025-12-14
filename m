From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] gopass-summon-provider: move to by-name
Date: Sun, 14 Dec 2025 02:56:12 +0000
Message-ID: <470593.patch.9bffde2ba66d@nixpkgs.nixlore.dev>
In-Reply-To: <470593@nixpkgs.nixlore.dev>
References: <470593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470593/commits/9bffde2ba66db0057c469f8c458a369b586d688c
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../go/gopass-summon-provider/package.nix     | 59 +++++++++++++++++++
 pkgs/tools/security/gopass/summon.nix         | 59 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 59 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/go/gopass-summon-provider/package.nix
 delete mode 100644 pkgs/tools/security/gopass/summon.nix

diff --git a/pkgs/by-name/go/gopass-summon-provider/package.nix b/pkgs/by-name/go/gopass-summon-provider/package.nix
new file mode 100644
index 000000000000..599daa4b4bce
--- /dev/null
+++ b/pkgs/by-name/go/gopass-summon-provider/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+  gopass,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gopass-summon-provider";
+  version = "1.16.1";
+
+  src = fetchFromGitHub {
+    owner = "gopasspw";
+    repo = "gopass-summon-provider";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-j3N/snUCsw/NlMQO9CoVRf6JCG48DEHqrJnZ7wiVUPk=";
+  };
+
+  vendorHash = "sha256-FhS79dSY9FjlScoXd6EbYRRwEBObZLO9g/SXBEXQpjM=";
+
+  subPackages = [ "." ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+    "-X main.commit=${finalAttrs.src.rev}"
+  ];
+
+  postFixup = ''
+    wrapProgram $out/bin/gopass-summon-provider \
+      --prefix PATH : "${gopass.wrapperPath}"
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+    gopass
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  preVersionCheck = ''
+    gopass setup --name "user" --email "user@localhost"
+  '';
+
+  meta = {
+    description = "Gopass Summon Provider";
+    homepage = "https://github.com/gopasspw/gopass-summon-provider";
+    changelog = "https://github.com/gopasspw/gopass-summon-provider/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sikmir ];
+    mainProgram = "gopass-summon-provider";
+  };
+})
diff --git a/pkgs/tools/security/gopass/summon.nix b/pkgs/tools/security/gopass/summon.nix
deleted file mode 100644
index 599daa4b4bce..000000000000
--- a/pkgs/tools/security/gopass/summon.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  makeWrapper,
-  gopass,
-  versionCheckHook,
-  writableTmpDirAsHomeHook,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "gopass-summon-provider";
-  version = "1.16.1";
-
-  src = fetchFromGitHub {
-    owner = "gopasspw";
-    repo = "gopass-summon-provider";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-j3N/snUCsw/NlMQO9CoVRf6JCG48DEHqrJnZ7wiVUPk=";
-  };
-
-  vendorHash = "sha256-FhS79dSY9FjlScoXd6EbYRRwEBObZLO9g/SXBEXQpjM=";
-
-  subPackages = [ "." ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=${finalAttrs.version}"
-    "-X main.commit=${finalAttrs.src.rev}"
-  ];
-
-  postFixup = ''
-    wrapProgram $out/bin/gopass-summon-provider \
-      --prefix PATH : "${gopass.wrapperPath}"
-  '';
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [
-    versionCheckHook
-    writableTmpDirAsHomeHook
-    gopass
-  ];
-  versionCheckKeepEnvironment = [ "HOME" ];
-  preVersionCheck = ''
-    gopass setup --name "user" --email "user@localhost"
-  '';
-
-  meta = {
-    description = "Gopass Summon Provider";
-    homepage = "https://github.com/gopasspw/gopass-summon-provider";
-    changelog = "https://github.com/gopasspw/gopass-summon-provider/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ sikmir ];
-    mainProgram = "gopass-summon-provider";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 105a4c615f1c..278617b29e5a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1647,8 +1647,6 @@ with pkgs;
 
   git-credential-gopass = callPackage ../tools/security/gopass/git-credential.nix { };
 
-  gopass-summon-provider = callPackage ../tools/security/gopass/summon.nix { };
-
   kerf = kerf_1; # kerf2 is WIP
   kerf_1 = callPackage ../development/interpreters/kerf {
     stdenv = clangStdenv;
