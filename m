From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.trio-websocket: disable flaky test on Darwin
Date: Thu, 19 Mar 2026 18:45:24 +0000
Message-ID: <501383.patch.985193c215d8@nixpkgs.nixlore.dev>
In-Reply-To: <501383@nixpkgs.nixlore.dev>
References: <501383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501383/commits/985193c215d80e2bf77ee2e5c65e6ec8ffd956f4
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trio-websocket/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/trio-websocket/default.nix b/pkgs/development/python-modules/trio-websocket/default.nix
index 544d767cbdf4..225361913126 100644
--- a/pkgs/development/python-modules/trio-websocket/default.nix
+++ b/pkgs/development/python-modules/trio-websocket/default.nix
@@ -55,6 +55,9 @@ buildPythonPackage rec {
     "test_server_close_timeout"
     "test_server_handler_exit"
     "test_server_open_timeout"
+    # Race condition
+    # ValueError: Connection already closed
+    "test_open_websocket_internal_exc"
   ];
 
   __darwinAllowLocalNetworking = true;
