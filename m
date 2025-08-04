From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pdm: fix build with dep-logic-0.5.2
Date: Mon, 04 Aug 2025 06:22:38 +0000
Message-ID: <430838.patch.296d4b4a3d95@nixpkgs.nixlore.dev>
In-Reply-To: <430838@nixpkgs.nixlore.dev>
References: <430838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430838/commits/296d4b4a3d95178ecd066791214ee00a05274b67
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdm/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/pd/pdm/package.nix b/pkgs/by-name/pd/pdm/package.nix
index 7bddb9c35873..486cbe9b3c1d 100644
--- a/pkgs/by-name/pd/pdm/package.nix
+++ b/pkgs/by-name/pd/pdm/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3,
   fetchFromGitHub,
+  fetchpatch,
   runtimeShell,
   installShellFiles,
   testers,
@@ -40,6 +41,14 @@ python.pkgs.buildPythonApplication rec {
     hash = "sha256-z2p7guCQrKpDSYRHaGcHuwoTDsprrvJo9SH3sGBILSQ=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-build-with-dep-logic-0.5.2.patch";
+      url = "https://github.com/pdm-project/pdm/commit/d2b1c578622c94093b70d9370c80e3af6fec611e.patch";
+      hash = "sha256-RwwYjk52Zg+h3LX9LOnS2eNfWr8N7zGqz+COXZclWwE=";
+    })
+  ];
+
   pythonRelaxDeps = [ "hishel" ];
 
   nativeBuildInputs = [ installShellFiles ];
