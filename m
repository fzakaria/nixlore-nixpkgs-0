From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trio-websocket: disable failing test due to race condition on Darwin
Date: Sun, 19 Apr 2026 17:30:09 +0000
Message-ID: <511502.patch.2acf7cd60349@nixpkgs.nixlore.dev>
In-Reply-To: <511502@nixpkgs.nixlore.dev>
References: <511502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511502/commits/2acf7cd603498a4d02b9f0489f0bd59a086f8ad9
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trio-websocket/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/trio-websocket/default.nix b/pkgs/development/python-modules/trio-websocket/default.nix
index 544d767cbdf4..876482b7f855 100644
--- a/pkgs/development/python-modules/trio-websocket/default.nix
+++ b/pkgs/development/python-modules/trio-websocket/default.nix
@@ -55,6 +55,9 @@ buildPythonPackage rec {
     "test_server_close_timeout"
     "test_server_handler_exit"
     "test_server_open_timeout"
+    # Race condition
+    # https://github.com/python-trio/trio-websocket/issues/202
+    "test_open_websocket_internal_exc"
   ];
 
   __darwinAllowLocalNetworking = true;
