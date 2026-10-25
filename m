From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperless-ngx: disable failing test
Date: Sun, 25 Oct 2026 19:41:40 +0000
Message-ID: <578957.patch.bc33dfa425cf@nixpkgs.nixlore.dev>
In-Reply-To: <578957@nixpkgs.nixlore.dev>
References: <578957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578957/commits/bc33dfa425cf8e8a6bfb2998893b208b4b2664ea
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index ef6f5a0ace76..d3d0c12c0007 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -274,6 +274,8 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     # flaky test:
     #   ValueError: Failed to open file for read: 'FileDoesNotExist("meta.json")'
     "src/documents/tests/test_permission_filtering_security.py::TestTrashRestorePermissionBoundary::test_restore_allows_document_with_explicit_delete_permission"
+    # OSError: [Errno 95] Operation not supported
+    "src/documents/tests/test_management_exporter.py::TestExportDerivedFileNameCollisions::test_long_titles_export_within_file_name_limit"
   ];
 
   doCheck = !stdenv.hostPlatform.isDarwin;
