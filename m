From: "gbhu753" <gbhu753@aucklanduni.ac.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modctl: init at 0.2.2
Date: Wed, 24 Jun 2026 13:08:55 +0000
Message-ID: <534943.patch.915ab5100038@nixpkgs.nixlore.dev>
In-Reply-To: <534943@nixpkgs.nixlore.dev>
References: <534943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534943/commits/915ab5100038202fa261909fece20a217e8a0d05
X-GitHub-Login: GBHU753
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    |  6 +++++
 pkgs/by-name/mo/modctl/package.nix | 42 ++++++++++++++++++++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/mo/modctl/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 76bf3a20c3a3..993c49962ae4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9728,6 +9728,12 @@
     githubId = 37017396;
     name = "gbtb";
   };
+  gbhu753 = {
+    email = "me@gurjotbhullar.com";
+    github = "GBHU753";
+    githubId = 100983240;
+    name = "Gurjot Bhullar";
+  };
   gcleroux = {
     email = "guillaume@cleroux.dev";
     github = "gcleroux";
diff --git a/pkgs/by-name/mo/modctl/package.nix b/pkgs/by-name/mo/modctl/package.nix
new file mode 100644
index 000000000000..24e3dbcee81e
--- /dev/null
+++ b/pkgs/by-name/mo/modctl/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "modctl";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "modelpack";
+    repo = "modctl";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-A7s2jM+hR5WgeiWzPjjfS/AJy35x6kzewIucz713zLc=";
+  };
+
+  vendorHash = "sha256-S1ygAZO3bTFi/3pwmNYE7P/Vqg7AVHpH5YRJ3yzzvyo=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/modelpack/modctl/pkg/version.GitVersion=v${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/modctl --help > /dev/null
+    $out/bin/modctl version 2>&1 | grep -q "v${finalAttrs.version}"
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "CLI tool for managing OCI model artifacts based on Model Spec";
+    homepage = "https://github.com/modelpack/modctl";
+    changelog = "https://github.com/modelpack/modctl/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ gbhu753 ];
+    mainProgram = "modctl";
+  };
+})
