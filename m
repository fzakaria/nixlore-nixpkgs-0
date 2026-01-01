From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/53] python3Packages.langchain-classic: enable automatic updates
Date: Thu, 01 Jan 2026 17:54:36 +0000
Message-ID: <475972.patch.b4c50d45ec36@nixpkgs.nixlore.dev>
In-Reply-To: <475972@nixpkgs.nixlore.dev>
References: <475972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475972/commits/b4c50d45ec36fd7d2014e1b1d5ea90d29fbddf65
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f53c87425f13528da815d17459982547609670d9)
---
 .../python-modules/langchain-classic/default.nix           | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/langchain-classic/default.nix b/pkgs/development/python-modules/langchain-classic/default.nix
index a2918077e6d5..2e8574b00ea0 100644
--- a/pkgs/development/python-modules/langchain-classic/default.nix
+++ b/pkgs/development/python-modules/langchain-classic/default.nix
@@ -35,6 +35,9 @@
   responses,
   syrupy,
   toml,
+
+  # update
+  gitUpdater,
 }:
 
 buildPythonPackage rec {
@@ -106,7 +109,9 @@ buildPythonPackage rec {
   # Bulk updater selects wrong tag (there is no tag for this yet)
   passthru = {
     skipBulkUpdate = true;
-    updateScript = false;
+    updateScript = gitUpdater {
+      rev-prefix = "langchain-classic==";
+    };
   };
 
   pythonImportsCheck = [ "langchain_classic" ];
