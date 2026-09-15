From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] octoprint.plugins.curaenginelegacy: fix broken plugin import on Python >= 3.13
Date: Tue, 15 Sep 2026 04:05:42 +0000
Message-ID: <563428.patch.309dd3bd6fdb@nixpkgs.nixlore.dev>
In-Reply-To: <563428@nixpkgs.nixlore.dev>
References: <563428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563428/commits/309dd3bd6fdbfe1c474fbded8733513caa917b9b
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

profile.py imports the Python 2 compatibility shim basestring (and the
unused unicode) from past.builtins (part of the future package), which
isn't declared as a dependency upstream and is unsupported on Python
>= 3.13 in nixpkgs (future is disabled = pythonAtLeast "3.13"), so the
plugin fails to load entirely:

  ModuleNotFoundError: No module named 'past'

basestring is only used for isinstance checks here, so patch out the
dead Python 2 codepath instead of depending on the unsupported future
package, same as the displaylayerprogress fix in this file.

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index ff4936be5675..50903d62308c 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -118,6 +118,16 @@ in
       sha256 = "sha256-54siSmzgPlnCRpkpZhXU9theNQ3hqL3j+Ip4Ie2w2vA=";
     };
 
+    # Plugin imports the Python 2 compatibility shim `basestring` from
+    # `past.builtins` (part of the `future` package), which isn't declared
+    # as a dependency upstream and is unsupported on Python >= 3.13. It's
+    # only used for isinstance checks here, so drop the dead Python 2
+    # codepath instead of depending on the unsupported `future` package.
+    postPatch = ''
+      substituteInPlace octoprint_curalegacy/profile.py \
+        --replace-fail "from past.builtins import basestring, unicode" "basestring = (bytes, str); unicode = str"
+    '';
+
     meta = {
       description = "Plugin for slicing via Cura Legacy from within OctoPrint";
       homepage = "https://github.com/OctoPrint/OctoPrint-CuraEngineLegacy";
