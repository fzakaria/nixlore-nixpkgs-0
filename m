From: "kpbaks" <kristoffer.pbs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitst: init at 0.1.16
Date: Tue, 29 Sep 2026 09:07:36 +0000
Message-ID: <568187.patch.5ed8ee0371c5@nixpkgs.nixlore.dev>
In-Reply-To: <568187@nixpkgs.nixlore.dev>
References: <568187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568187/commits/5ed8ee0371c55422c16466d087166827eeacb8ae
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dfallman/gitst

Assisted-by: nix-init
---
 pkgs/by-name/gi/gitst/package.nix | 53 +++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitst/package.nix

diff --git a/pkgs/by-name/gi/gitst/package.nix b/pkgs/by-name/gi/gitst/package.nix
new file mode 100644
index 000000000000..6087e5256cfe
--- /dev/null
+++ b/pkgs/by-name/gi/gitst/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  writableTmpDirAsHomeHook,
+  git,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gitst";
+  version = "0.1.16";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dfallman";
+    repo = "gitst";
+    tag = finalAttrs.version;
+    hash = "sha256-UaDbD6wD1iZDcq5MW2E8TfFcAsssliETv7d1qPCB25k=";
+  };
+
+  cargoHash = "sha256-5Q+mSwTwlw8thVVwNGCKIpS/j3eA33/MY2sJyl7TbOI=";
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+    git
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/gitst \
+      --prefix PATH : ${lib.makeBinPath [ git ]}
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Real-time, glanceable interactive git status for the terminal";
+    homepage = "https://github.com/dfallman/gitst";
+    changelog = "https://github.com/dfallman/gitst/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "gitst";
+  };
+})
