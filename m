From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-classic: disable automatic updates
Date: Sat, 13 Dec 2025 18:39:22 +0000
Message-ID: <470520.patch.a9a3c1de1853@nixpkgs.nixlore.dev>
In-Reply-To: <470520@nixpkgs.nixlore.dev>
References: <470520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470520/commits/a9a3c1de18536e52236ca2e4c220e01fb242c51b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Langchain isn't shipping tagged updates and r-ryamtm keeps assigning tags on update. Disabled.
---
 .../development/python-modules/langchain-classic/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/langchain-classic/default.nix b/pkgs/development/python-modules/langchain-classic/default.nix
index 568329772527..a2918077e6d5 100644
--- a/pkgs/development/python-modules/langchain-classic/default.nix
+++ b/pkgs/development/python-modules/langchain-classic/default.nix
@@ -104,7 +104,10 @@ buildPythonPackage rec {
   ];
 
   # Bulk updater selects wrong tag (there is no tag for this yet)
-  passthru.skipBulkUpdate = true;
+  passthru = {
+    skipBulkUpdate = true;
+    updateScript = false;
+  };
 
   pythonImportsCheck = [ "langchain_classic" ];
 
