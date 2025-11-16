From: "chemonke" <chemonke@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] added a test that checks for successfull build by matching a string from the --help option
Date: Sun, 16 Nov 2025 11:00:04 +0000
Message-ID: <462189.patch.5a89cb658fb5@nixpkgs.nixlore.dev>
In-Reply-To: <462189@nixpkgs.nixlore.dev>
References: <462189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462189/commits/5a89cb658fb519347ebc73db42ab69cc5c4e5171
X-GitHub-Login: chemonke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rabbit/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ra/rabbit/package.nix b/pkgs/by-name/ra/rabbit/package.nix
index 1752f43cf636..7c4bde1c8241 100644
--- a/pkgs/by-name/ra/rabbit/package.nix
+++ b/pkgs/by-name/ra/rabbit/package.nix
@@ -3,6 +3,8 @@
   python3,
   fetchFromGitHub,
   fetchPypi,
+  testers,
+  rabbit,
 }:
 
 let
@@ -86,6 +88,12 @@ python3'.pkgs.buildPythonApplication {
 
   pythonImportsCheck = [ "rabbit" ];
 
+  passthru.tests.version = testers.testVersion {
+    package = rabbit;
+    command = "rabbit --help";
+    version = "RABBIT is an Activity Based Bot Identification Tool";
+  };
+
   meta = {
     description = "Tool for identifying bot accounts based on their recent GitHub event history";
     homepage = "https://github.com/natarajan-chidambaram/RABBIT";
