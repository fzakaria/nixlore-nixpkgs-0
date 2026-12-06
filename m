From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-toolsai.jupyter: drop synthetic install timestamp
Date: Sun, 06 Dec 2026 18:58:29 +0000
Message-ID: <598415.patch.675c93342a92@nixpkgs.nixlore.dev>
In-Reply-To: <598415@nixpkgs.nixlore.dev>
References: <598415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598415/commits/675c93342a922afe61d82ac417f20a59a8ac8c68
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 .../vscode/extensions/ms-toolsai.jupyter/default.nix     | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-toolsai.jupyter/default.nix b/pkgs/applications/editors/vscode/extensions/ms-toolsai.jupyter/default.nix
index 414b384fb37e..47164ef69485 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-toolsai.jupyter/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-toolsai.jupyter/default.nix
@@ -19,16 +19,15 @@ vscode-utils.buildVscodeMarketplaceExtension {
   ];
 
   postPatch = ''
-    # Patch 'packages.json' so that the expected '__metadata' field exists.
-    # This works around observed extension load failure on vscode's attempt
-    # to rewrite 'packages.json' with this new information.
+    # Prepopulate extension identity metadata for the read-only package.
+    # An installedTimestamp without a size triggers VS Code's size migration,
+    # which follows the temp symlink and tries to rewrite package.json.
     print_jq_query() {
         cat <<"EOF"
     .__metadata = {
       "id": "6c2f1801-1e7f-45b2-9b5c-7782f1e076e8",
       "publisherId": "ac8eb7c9-3e59-4b39-8040-f0484d8170ce",
-      "publisherDisplayName": "Microsoft",
-      "installedTimestamp": 0
+      "publisherDisplayName": "Microsoft"
     }
     EOF
     }
