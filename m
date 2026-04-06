From: "Yiheng He" <yiheng.he@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] anki: show addon user_file writes
Date: Mon, 06 Apr 2026 14:37:56 +0000
Message-ID: <507286.patch.344735ba4488@nixpkgs.nixlore.dev>
In-Reply-To: <507286@nixpkgs.nixlore.dev>
References: <507286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507286/commits/344735ba44884ca665871296da0aa6529b299e3e
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/with-addons.nix | 56 +++++++++++++++++++++++++++-
 1 file changed, 55 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/anki/with-addons.nix b/pkgs/by-name/an/anki/with-addons.nix
index f86018341fb4..37bea9e71110 100644
--- a/pkgs/by-name/an/anki/with-addons.nix
+++ b/pkgs/by-name/an/anki/with-addons.nix
@@ -54,9 +54,15 @@ let
       pname = "nixos";
       version = "1.0";
       src = writeTextDir "__init__.py" ''
+        import builtins
+        import io
+        import json
+        from pathlib import Path
         import aqt
         from aqt.qt import QMessageBox
-        import json
+
+        ADDONS_PATH = Path(aqt.mw.addonManager.addonsFolder()).expanduser().absolute()
+
 
         def addons_dialog_will_show(dialog: aqt.addons.AddonsDialog) -> None:
           dialog.setEnabled(False)
@@ -80,8 +86,56 @@ let
           message_box.setDetailedText(json.dumps(conf))
           message_box.exec()
 
+
+        class _InterceptedWrite(io.StringIO):
+          def __init__(self, path: str):
+            super().__init__()
+            self.path = path
+
+          def close(self):
+            if self.closed:
+              return
+            text = self.getvalue()
+            super().close()
+            message_box = QMessageBox(
+              QMessageBox.Icon.Warning,
+              "NixOS Info",
+              (f"An attempt was made to write to the user_file at {self.path}<br>"
+                "See <a href='https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/an/anki/with-addons.nix'>"
+                "github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/an/anki/with-addons.nix</a>"
+                " for how to configure add-ons managed by NixOS."
+              ),
+            )
+            message_box.setDetailedText(text)
+            message_box.exec()
+
+
+        def open_hook(real_open, file, mode="r", *args, **kwargs):
+          target = Path(file).expanduser().absolute()
+          base_path = Path(ADDONS_PATH).expanduser().absolute()
+          if target.is_relative_to(base_path):
+            parts = target.relative_to(base_path).parts
+            is_user_file = len(parts) >= 2 and parts[1] == "user_files"
+            if is_user_file and any(m in mode for m in "wax+"):
+              return _InterceptedWrite(file)
+          return real_open(file, mode, *args, **kwargs)
+
+
+        def builtin_open_hook(file, mode="r", *args, **kwargs):
+            return open_hook(_real_builtin_open, file, mode, *args, **kwargs)
+
+
+        def io_open_hook(file, mode="r", *args, **kwargs):
+            return open_hook(_real_io_open, file, mode, *args, **kwargs)
+
+
         aqt.gui_hooks.addons_dialog_will_show.append(addons_dialog_will_show)
         aqt.mw.addonManager.writeConfig = addon_tried_to_write_config
+
+        _real_builtin_open = builtins.open
+        _real_io_open = io.open
+        builtins.open = builtin_open_hook
+        io.open = io_open_hook
       '';
       meta.maintainers = with lib.maintainers; [ junestepp ];
     })
