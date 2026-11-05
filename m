From: "brudel" <brudel13742@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] rembg: fix mcp compatibility
Date: Thu, 05 Nov 2026 03:09:45 +0000
Message-ID: <583437.patch.49d5e57c4bd0@nixpkgs.nixlore.dev>
In-Reply-To: <583437@nixpkgs.nixlore.dev>
References: <583437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583437/commits/49d5e57c4bd07eebf90771bba409b38dc1124563
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode, claude-opus-5-5
---
 pkgs/by-name/re/rembg/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/rembg/package.nix b/pkgs/by-name/re/rembg/package.nix
index c6cab6631a65..727952a7cd78 100644
--- a/pkgs/by-name/re/rembg/package.nix
+++ b/pkgs/by-name/re/rembg/package.nix
@@ -1,3 +1,11 @@
 { python3Packages }:
 
-python3Packages.toPythonApplication (python3Packages.rembg.override { withCli = true; })
+let
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      # Necessary until gradio works with mcp 2.x
+      mcp = final.mcp_1;
+    }
+  );
+in
+pythonPackages.toPythonApplication (pythonPackages.rembg.override { withCli = true; })
