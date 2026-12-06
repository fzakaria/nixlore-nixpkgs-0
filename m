From: "danielrousseaug" <danielrousseaug@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-cli: fix Python 3.14 compatibility
Date: Sun, 06 Dec 2026 23:24:54 +0000
Message-ID: <598502.patch.afc140880c36@nixpkgs.nixlore.dev>
In-Reply-To: <598502@nixpkgs.nixlore.dev>
References: <598502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598502/commits/afc140880c3664bdafb0051975c2d4a5ea0cf559
X-GitHub-Login: danielrousseaug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ho/home-assistant-cli/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ho/home-assistant-cli/package.nix b/pkgs/by-name/ho/home-assistant-cli/package.nix
index a332a5e2eb80..98a19a0f6350 100644
--- a/pkgs/by-name/ho/home-assistant-cli/package.nix
+++ b/pkgs/by-name/ho/home-assistant-cli/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   python3,
   installShellFiles,
 }:
@@ -18,6 +19,15 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-LF6JXELAP3Mvta3RuDUs4UiQ7ptNFh0vZmPh3ICJFRY=";
   };
 
+  patches = [
+    # https://github.com/home-assistant-ecosystem/home-assistant-cli/pull/457
+    (fetchpatch {
+      name = "replace-asyncio-get-event-loop.patch";
+      url = "https://github.com/home-assistant-ecosystem/home-assistant-cli/commit/184cc48b4b9e4c6df8817e05fa3258b3b52caa91.patch";
+      hash = "sha256-xGXfrvwP3+Wva0S7Sv9eRCt3n5PaKLQxmdHPYp1Ew8M=";
+    })
+  ];
+
   pythonRelaxDeps = true;
 
   build-system = with python3.pkgs; [ poetry-core ];
