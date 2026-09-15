From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] python3Packages.langgraph-store-mongodb: 0.3.0 -> 0.4.0
Date: Tue, 15 Sep 2026 21:51:35 +0000
Message-ID: <563722.patch.4207fd0fcf46@nixpkgs.nixlore.dev>
In-Reply-To: <563722@nixpkgs.nixlore.dev>
References: <563722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563722/commits/4207fd0fcf46c2e0db2702c89cbdb983d68e4c37
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-55253.
---
 .../python-modules/langgraph-store-mongodb/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-store-mongodb/default.nix b/pkgs/development/python-modules/langgraph-store-mongodb/default.nix
index c4533c3a4cfc..6d5299896bd9 100644
--- a/pkgs/development/python-modules/langgraph-store-mongodb/default.nix
+++ b/pkgs/development/python-modules/langgraph-store-mongodb/default.nix
@@ -46,8 +46,8 @@ buildPythonPackage (finalAttrs: {
     skipBulkUpdate = true;
     updateScript = nix-update-script {
       extraArgs = [
-        "-vr"
-        "libs/langgraph-store-mongodb/v(.*)"
+        "--version-regex"
+        "libs/langgraph-store-mongodb/v(.+)"
       ];
     };
   };
