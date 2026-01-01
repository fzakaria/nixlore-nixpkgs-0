From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/53] python3Packages.langchain-classic: disable bulk update
Date: Thu, 01 Jan 2026 17:54:13 +0000
Message-ID: <475972.patch.4dd46050f675@nixpkgs.nixlore.dev>
In-Reply-To: <475972@nixpkgs.nixlore.dev>
References: <475972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475972/commits/4dd46050f67552c72e00e274de6e71b8e5bf1a84
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't have a tagged release yet and bulk update keeps assigning a tag.

(cherry picked from commit 5649ce33cb41056062cde1e03ff53b0dbb07ca1b)
---
 pkgs/development/python-modules/langchain-classic/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-classic/default.nix b/pkgs/development/python-modules/langchain-classic/default.nix
index 18bf037bebc9..568329772527 100644
--- a/pkgs/development/python-modules/langchain-classic/default.nix
+++ b/pkgs/development/python-modules/langchain-classic/default.nix
@@ -103,6 +103,9 @@ buildPythonPackage rec {
     "test_socket_disabled"
   ];
 
+  # Bulk updater selects wrong tag (there is no tag for this yet)
+  passthru.skipBulkUpdate = true;
+
   pythonImportsCheck = [ "langchain_classic" ];
 
   meta = {
