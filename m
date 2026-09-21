From: "Arschik" <arschik15@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] responder: write capture logs to a writable path
Date: Mon, 21 Sep 2026 14:37:24 +0000
Message-ID: <565566.patch.90f24a834113@nixpkgs.nixlore.dev>
In-Reply-To: <565566@nixpkgs.nixlore.dev>
References: <565566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565566/commits/90f24a8341133a48a008e52754129dc1ef1ca5bc
X-GitHub-Login: Arschik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SaveToDb() builds the per-host log path from ResponderPATH, which under
Nix lives in the read-only store. The failing write aborts the function
before the captured hash is printed, so the DB row is written but nothing
appears on the console. Route LogDir (settings.py) and the SaveToDb path
(utils.py) to /tmp/Responder, matching the existing DB and session-log
handling in this derivation.
---
 pkgs/by-name/re/responder/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/re/responder/package.nix b/pkgs/by-name/re/responder/package.nix
index 66e68a58fd00..a0e51d04c181 100644
--- a/pkgs/by-name/re/responder/package.nix
+++ b/pkgs/by-name/re/responder/package.nix
@@ -44,6 +44,21 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       --replace-fail "Config-Responder.log" "/tmp/Responder/Config-Responder.log" \
       --replace-fail "Responder.db" "/tmp/Responder/Responder.db"
 
+    # === Fix 1: Responder don't want to print hashes in console ===
+    # settings.py nails LogDir to ResponderPATH (the store),
+    # and utils.py in SaveToDb() rebuilds the same path by hand.
+    # The failing write into the read-only store aborts the function right before print().
+    # Redirect both paths to /tmp/Responder/logs (where the DB and session logs already live).
+    substituteInPlace $out/share/Responder/settings.py \
+      --replace-fail "self.LogDir = os.path.join(self.ResponderPATH, 'logs')" \
+                    "self.LogDir = '/tmp/Responder/logs'" \
+      --replace-fail "os.mkdir(self.LogDir)" \
+                    "os.makedirs(self.LogDir, exist_ok=True)"
+
+    substituteInPlace $out/share/Responder/utils.py \
+      --replace-fail "os.path.join(settings.Config.ResponderPATH, 'logs', fname)" \
+                    "os.path.join(settings.Config.LogDir, fname)"
+
     runHook postInstall
   '';
 
