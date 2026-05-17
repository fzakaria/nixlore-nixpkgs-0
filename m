From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] python3Packages.cmd2: disable failing test
Date: Sun, 17 May 2026 21:11:40 +0000
Message-ID: <521373.patch.1aaa1baa60ff@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373/commits/1aaa1baa60ff884f0cd68fa3ca969b6fc9237860
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to expecting a rich version lt 15. Upstream yanked the test
after the rich 15 update.
---
 pkgs/development/python-modules/cmd2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/cmd2/default.nix b/pkgs/development/python-modules/cmd2/default.nix
index 464b1187d40d..1ea710021d18 100644
--- a/pkgs/development/python-modules/cmd2/default.nix
+++ b/pkgs/development/python-modules/cmd2/default.nix
@@ -46,6 +46,8 @@ buildPythonPackage rec {
     # Don't require vim for tests, it causes lots of rebuilds
     "test_find_editor_not_specified"
     "test_transcript"
+    # Removed upstream after rich 15 update
+    "test_from_ansi_wrapper"
   ];
 
   pythonImportsCheck = [ "cmd2" ];
