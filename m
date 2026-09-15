From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] octoprint.plugins.firmwareupdater: fix broken plugin import on Python >= 3.13
Date: Tue, 15 Sep 2026 04:05:43 +0000
Message-ID: <563428.patch.ccdf1fd95785@nixpkgs.nixlore.dev>
In-Reply-To: <563428@nixpkgs.nixlore.dev>
References: <563428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563428/commits/ccdf1fd9578544522260d9c042e3bf6994d2708e
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Imports the Python 2 compatibility shim basestring from past.builtins
(part of the future package), which isn't declared as a dependency
upstream and is unsupported on Python >= 3.13 in nixpkgs (future is
disabled = pythonAtLeast "3.13"), so the plugin fails to load entirely:

  ModuleNotFoundError: No module named 'past'

basestring is only used for isinstance checks here, so patch out the
dead Python 2 codepath instead of depending on the unsupported future
package, same as the displaylayerprogress fix in this file.

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index 50903d62308c..7ea207136b6f 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -220,6 +220,16 @@ in
 
     propagatedBuildInputs = with super; [ pyserial ];
 
+    # Plugin imports the Python 2 compatibility shim `basestring` from
+    # `past.builtins` (part of the `future` package), which isn't declared
+    # as a dependency upstream and is unsupported on Python >= 3.13. It's
+    # only used for isinstance checks here, so drop the dead Python 2
+    # codepath instead of depending on the unsupported `future` package.
+    postPatch = ''
+      substituteInPlace octoprint_firmwareupdater/__init__.py \
+        --replace-fail "from past.builtins import basestring" "basestring = (bytes, str)"
+    '';
+
     meta = {
       description = "Printer Firmware Updater";
       homepage = "https://github.com/OctoPrint/OctoPrint-FirmwareUpdater";
