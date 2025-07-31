From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] nixos/tests/prosody: use writeShellScriptBin wrapper
Date: Thu, 31 Jul 2025 22:22:57 +0000
Message-ID: <429967.patch.33f41baebd9a@nixpkgs.nixlore.dev>
In-Reply-To: <429967@nixpkgs.nixlore.dev>
References: <429967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429967/commits/33f41baebd9aa73a4d12bcf08051b339c0d8eaa0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/xmpp/prosody.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/xmpp/prosody.nix b/nixos/tests/xmpp/prosody.nix
index 08c49637918c..abed11e5308a 100644
--- a/nixos/tests/xmpp/prosody.nix
+++ b/nixos/tests/xmpp/prosody.nix
@@ -15,8 +15,7 @@ let
   # test interactively.
   createUsers =
     pkgs:
-    pkgs.writeScriptBin "create-prosody-users" ''
-      #!${pkgs.bash}/bin/bash
+    pkgs.writeShellScriptBin "create-prosody-users" ''
       set -e
       prosodyctl register cthon98 example.com nothunter2
       prosodyctl register azurediamond example.com hunter2
@@ -24,8 +23,7 @@ let
   # Deletes the test users.
   delUsers =
     pkgs:
-    pkgs.writeScriptBin "delete-prosody-users" ''
-      #!${pkgs.bash}/bin/bash
+    pkgs.writeShellScriptBin "delete-prosody-users" ''
       set -e
       prosodyctl deluser cthon98@example.com
       prosodyctl deluser azurediamond@example.com
