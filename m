From: "Andras Horvath" <andras.horvath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] marathon: add package to nixpkgs.
Date: Fri, 15 May 2026 11:45:30 +0000
Message-ID: <520410.patch.4a4f5189e0a2@nixpkgs.nixlore.dev>
In-Reply-To: <520410@nixpkgs.nixlore.dev>
References: <520410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520410/commits/4a4f5189e0a2cf5f998015b89bfa45ea067d24b1
X-GitHub-Login: raas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marathon is a workflow runner for long-running workflows.
---
 pkgs/by-name/ma/marathon/package.nix | 34 ++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ma/marathon/package.nix

diff --git a/pkgs/by-name/ma/marathon/package.nix b/pkgs/by-name/ma/marathon/package.nix
new file mode 100644
index 000000000000..7e2752f5c304
--- /dev/null
+++ b/pkgs/by-name/ma/marathon/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitLab,
+  installShellFiles,
+}:
+
+buildGoModule (finalAttrs: {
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
