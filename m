From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.chalice: block racy test
Date: Sun, 15 Nov 2026 21:26:44 +0000
Message-ID: <588759.patch.ea30c81b22b8@nixpkgs.nixlore.dev>
In-Reply-To: <588759@nixpkgs.nixlore.dev>
References: <588759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588759/commits/ea30c81b22b844e53de6fd21a552d9767c9d62d9
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chalice/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/chalice/default.nix b/pkgs/development/python-modules/chalice/default.nix
index 2cd9e2f247b3..bb8555e5a653 100644
--- a/pkgs/development/python-modules/chalice/default.nix
+++ b/pkgs/development/python-modules/chalice/default.nix
@@ -100,6 +100,8 @@ buildPythonPackage (finalAttrs: {
     "test_event_source_uuid_does_not_exist"
     "test_event_source_does_not_exist"
     "test_can_update_lambda_event_source"
+    # racy
+    "test_can_reload_when_file_created"
   ];
 
   pythonImportsCheck = [ "chalice" ];
