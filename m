From: "Andras Horvath" <andras.horvath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] marathon: add package to nixpkgs
Date: Fri, 15 May 2026 13:44:10 +0000
Message-ID: <520446.patch.869c8e1516a1@nixpkgs.nixlore.dev>
In-Reply-To: <520446@nixpkgs.nixlore.dev>
References: <520446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520446/commits/869c8e1516a1a2cffe0c992085ab0d98a3fea930
X-GitHub-Login: raas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marathon is a workflow runner for long-running workflows.
---
 pkgs/by-name/ma/marathon/package.nix | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ma/marathon/package.nix

diff --git a/pkgs/by-name/ma/marathon/package.nix b/pkgs/by-name/ma/marathon/package.nix
new file mode 100644
index 000000000000..f6688f2e5c5e
--- /dev/null
+++ b/pkgs/by-name/ma/marathon/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitLab,
+  installShellFiles,
+}:
+
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "marathon";
+  version = "1.00";
+
+  src = fetchFromGitLab {
+    owner = "andras.horvath1";
+    repo = "marathon";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0z0LrsSQFwoJZlMfEGPZei/dhFwOitfNmc7QBlJ+tiM=";
+  };
+
+  vendorHash = "sha256-U77l3cmqnseVotXw/qJIbL7ZR2UHkKFPddJ8Q6Q37iE=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installManPage marathon.1
+  '';
+
+  meta = {
+    description = "Personal task runner for long-running workflows";
+    homepage = "https://gitlab.com/andras.horvath1/marathon";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ raas ];
+    mainProgram = "marathon";
+  };
+})
