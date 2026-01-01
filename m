From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/53] python3Packages.langchain-classic: disable automatic updates
Date: Thu, 01 Jan 2026 17:54:14 +0000
Message-ID: <475972.patch.2fe95fea3aec@nixpkgs.nixlore.dev>
In-Reply-To: <475972@nixpkgs.nixlore.dev>
References: <475972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475972/commits/2fe95fea3aec05a2ae9901955eeacb3e385ee539
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Langchain isn't shipping tagged updates and r-ryamtm keeps assigning tags on update. Disabled.

(cherry picked from commit a9a3c1de18536e52236ca2e4c220e01fb242c51b)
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
 
