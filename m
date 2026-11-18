From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] python3Packages.phonenumberslite: disable updateScript
Date: Wed, 18 Nov 2026 17:49:04 +0000
Message-ID: <590011.patch.f05f65cb651c@nixpkgs.nixlore.dev>
In-Reply-To: <590011@nixpkgs.nixlore.dev>
References: <590011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590011/commits/f05f65cb651c35ce43f27fa455c326c2dc76fc0a
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a meta package with no src, and its version comes from phonenumbers, so the default nix-update script fails. It is updated with phonenumbers. No derivation changes.

Assisted-by: Claude Code
---
 pkgs/development/python-modules/phonenumberslite/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/phonenumberslite/default.nix b/pkgs/development/python-modules/phonenumberslite/default.nix
index c2e80c478607..bb75fcd7d244 100644
--- a/pkgs/development/python-modules/phonenumberslite/default.nix
+++ b/pkgs/development/python-modules/phonenumberslite/default.nix
@@ -8,6 +8,8 @@ mkPythonMetaPackage {
   inherit (phonenumbers) version;
   dependencies = [ phonenumbers ];
   optional-dependencies = phonenumbers.optional-dependencies or { };
+  # No src of its own, the version comes from phonenumbers
+  passthru.updateScript = null;
   meta = {
     inherit (phonenumbers.meta) changelog description homepage;
   };
