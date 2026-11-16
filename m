From: "squat" <lserven@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] semgrep: use mcp_1
Date: Mon, 16 Nov 2026 11:17:29 +0000
Message-ID: <588970.patch.35b1eaa294ff@nixpkgs.nixlore.dev>
In-Reply-To: <588970@nixpkgs.nixlore.dev>
References: <588970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588970/commits/35b1eaa294ffb43aa345b8847a9c041bcb927ea7
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

semgrep required MCP v1.

xref: https://github.com/NixOS/nixpkgs/pull/588331, https://github.com/NixOS/nixpkgs/pull/585157

Signed-off-by: squat <lserven@gmail.com>
---
 pkgs/by-name/se/semgrep/package.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix     |  1 -
 2 files changed, 10 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/se/semgrep/package.nix

diff --git a/pkgs/by-name/se/semgrep/package.nix b/pkgs/by-name/se/semgrep/package.nix
new file mode 100644
index 000000000000..aa178f2a0180
--- /dev/null
+++ b/pkgs/by-name/se/semgrep/package.nix
@@ -0,0 +1,10 @@
+{ python3Packages }:
+let
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      # semgrep is incompatible with mcp v2
+      mcp = final.mcp_1;
+    }
+  );
+in
+pythonPackages.toPythonApplication pythonPackages.semgrep
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a47584d91010..c563f1fce534 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2589,7 +2589,6 @@ with pkgs;
 
   segger-jlink-headless = callPackage ../by-name/se/segger-jlink/package.nix { headless = true; };
 
-  semgrep = python3.pkgs.toPythonApplication python3.pkgs.semgrep;
   inherit (semgrep.passthru) semgrep-core;
 
   seqdiag = with python3Packages; toPythonApplication seqdiag;
