From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] octoprint.plugins.displaylayerprogress: fix broken plugin import on Python >= 3.13
Date: Tue, 15 Sep 2026 04:05:40 +0000
Message-ID: <563428.patch.f0da0814c5f7@nixpkgs.nixlore.dev>
In-Reply-To: <563428@nixpkgs.nixlore.dev>
References: <563428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563428/commits/f0da0814c5f7d5cc511f517ab2e7cc562aa9e10d
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plugin's stringUtils.py imports the Python 2 compatibility shims
basestring/unicode from past.builtins (part of the future package), which
isn't declared as a dependency upstream and is unsupported on Python >= 3.13
in nixpkgs (future is `disabled = pythonAtLeast "3.13"`), so the plugin fails
to load entirely under OctoPrint's Python 3.13 environment:

  ModuleNotFoundError: No module named 'past'

Both basestring and unicode are only ever used as their Python 3 equivalents
here, so patch out the dead Python 2 codepath instead of depending on the
unsupported future package.

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index bd52b6873645..e7fef2ce11c7 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -158,6 +158,16 @@ in
       sha256 = "sha256-hhHc2SPixZCPJzCP8enMMWNYaYbNZAU0lNSx1B0d++4=";
     };
 
+    # Plugin imports the Python 2 compatibility shims `basestring`/`unicode`
+    # from `past.builtins` (part of the `future` package), which isn't
+    # declared as a dependency upstream and is unsupported on Python >= 3.13.
+    # Both names are only ever used as plain `str` aliases under Python 3, so
+    # drop the dead Python 2 codepath instead of depending on `future`.
+    postPatch = ''
+      substituteInPlace octoprint_DisplayLayerProgress/stringUtils.py \
+        --replace-fail "from past.builtins import basestring, unicode" "basestring = (bytes, str); unicode = str"
+    '';
+
     meta = {
       description = "OctoPrint-Plugin that sends the current progress of a print via M117 command";
       homepage = "https://github.com/OllisGit/OctoPrint-DisplayLayerProgress";
