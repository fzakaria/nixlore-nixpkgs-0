From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] python3Packages.langchain-classic: disable bulk update
Date: Sun, 16 Nov 2025 19:52:35 +0000
Message-ID: <462340.patch.5649ce33cb41@nixpkgs.nixlore.dev>
In-Reply-To: <462340@nixpkgs.nixlore.dev>
References: <462340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462340/commits/5649ce33cb41056062cde1e03ff53b0dbb07ca1b
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't have a tagged release yet and bulk update keeps assigning a tag.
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
