From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] python3Packages.asyncssh: disable failing test
Date: Sun, 05 Jul 2026 11:17:31 +0000
Message-ID: <538648.patch.8c795b0c8e5b@nixpkgs.nixlore.dev>
In-Reply-To: <538648@nixpkgs.nixlore.dev>
References: <538648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538648/commits/8c795b0c8e5bed2a23f4c833f3def9545a5d7c66
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was dropped in the last update but still keeps failing for me on
ZFS.
---
 pkgs/development/python-modules/asyncssh/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/asyncssh/default.nix b/pkgs/development/python-modules/asyncssh/default.nix
index a9a4c4c9de93..57caf4fc3b30 100644
--- a/pkgs/development/python-modules/asyncssh/default.nix
+++ b/pkgs/development/python-modules/asyncssh/default.nix
@@ -82,6 +82,8 @@ buildPythonPackage rec {
     "test_forward_remote"
     # Seems weirdly filesystem specific
     "test_put_name_too_long"
+    # SFTP copy ends up with an empty file on ZFS
+    "test_copy_max_requests"
   ];
 
   pythonImportsCheck = [ "asyncssh" ];
