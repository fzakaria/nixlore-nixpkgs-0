From: "cybardev" <50134239+cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyrefly: skip failing test till upstream fix
Date: Wed, 26 Nov 2025 01:03:10 +0000
Message-ID: <465116.patch.c03cb83e9da2@nixpkgs.nixlore.dev>
In-Reply-To: <465116@nixpkgs.nixlore.dev>
References: <465116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465116/commits/c03cb83e9da22018e2cdcb52e4dfb25dc06abf8d
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyrefly/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
index 41c354c1b52b..1ae2617b7aa2 100644
--- a/pkgs/by-name/py/pyrefly/package.nix
+++ b/pkgs/by-name/py/pyrefly/package.nix
@@ -34,6 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # FIX: tracking on https://github.com/facebook/pyrefly/issues/1667
     "--skip=test::lsp::lsp_interaction::configuration::test_pythonpath_change"
     "--skip=test::lsp::lsp_interaction::configuration::test_workspace_pythonpath_ignored_when_set_in_config_file"
+    "--skip=test::lsp::lsp_interaction::notebook_sync::test_notebook_publish_diagnostics"
   ];
 
   # requires unstable rust features
