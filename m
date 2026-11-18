From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/23] python3Packages.suds-community: disable updateScript
Date: Wed, 18 Nov 2026 17:49:03 +0000
Message-ID: <590011.patch.59558d5a4df6@nixpkgs.nixlore.dev>
In-Reply-To: <590011@nixpkgs.nixlore.dev>
References: <590011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590011/commits/59558d5a4df6f12f05554746b990bfb962c168c1
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a meta package with no src, and its version comes from suds, so the default nix-update script fails. It is updated with suds. No derivation changes.

Assisted-by: Claude Code
---
 pkgs/development/python-modules/suds-community/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/suds-community/default.nix b/pkgs/development/python-modules/suds-community/default.nix
index e3a9d8a12987..8aa10f38d0a1 100644
--- a/pkgs/development/python-modules/suds-community/default.nix
+++ b/pkgs/development/python-modules/suds-community/default.nix
@@ -8,6 +8,8 @@ mkPythonMetaPackage {
   inherit (suds) version;
   dependencies = [ suds ];
   optional-dependencies = suds.optional-dependencies or { };
+  # No src of its own, the version comes from suds
+  passthru.updateScript = null;
   meta = {
     inherit (suds.meta) changelog description homepage;
   };
