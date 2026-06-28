From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-monitor: 3.1.0 -> 4.0.0
Date: Sun, 28 Jun 2026 18:15:10 +0000
Message-ID: <536393.patch.cfd5429d2119@nixpkgs.nixlore.dev>
In-Reply-To: <536393@nixpkgs.nixlore.dev>
References: <536393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536393/commits/cfd5429d2119e051625f27317f9dc01b2856c9e2
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-monitor/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/claude-monitor/package.nix b/pkgs/by-name/cl/claude-monitor/package.nix
index b474ef62e23a..3cff1c73bc1e 100644
--- a/pkgs/by-name/cl/claude-monitor/package.nix
+++ b/pkgs/by-name/cl/claude-monitor/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "claude-monitor";
-  version = "3.1.0";
+  version = "4.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Maciek-roboblog";
     repo = "Claude-Code-Usage-Monitor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-v5ooniaN1iVerBW77/00SpghIVE1j8cl2WENcPnS66M=";
+    hash = "sha256-f/g8OygQYYfZqboTNePwCW3OxcH/wlvsHvL8Cv+iyCU=";
   };
 
   build-system = with python3Packages; [ setuptools ];
@@ -25,6 +25,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pyyaml
     pytz
     rich
+    wcwidth
   ];
 
   # Tests require Claude API access and local data files
@@ -39,7 +40,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       and get intelligent predictions about session limits.
     '';
     homepage = "https://github.com/Maciek-roboblog/Claude-Code-Usage-Monitor";
-    changelog = "https://github.com/Maciek-roboblog/Claude-Code-Usage-Monitor/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/Maciek-roboblog/Claude-Code-Usage-Monitor/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ iamanaws ];
     mainProgram = "claude-monitor";
