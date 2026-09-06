From: "VykosMolt" <illjaesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autorandr: allow profiles without a mode
Date: Sun, 06 Sep 2026 19:41:46 +0000
Message-ID: <560656.patch.d7a5bc19b27c@nixpkgs.nixlore.dev>
In-Reply-To: <560656@nixpkgs.nixlore.dev>
References: <560656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560656/commits/d7a5bc19b27c36781f18005c0d3e73e5017cbd79
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

autorandr crashed with KeyError 'mode' when an enabled output had no
mode, which the NixOS module allows. Skip the framebuffer size hint in
that case and let xrandr choose.

Fixes #557674

Assisted-by: Claude Code (Claude Fable 5.1)
Co-Authored-By: Claude Fable 5.1 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_017BRSfkVqsVtFHCs43Yo2KF
---
 pkgs/by-name/au/autorandr/0002-optional-mode.patch | 14 ++++++++++++++
 pkgs/by-name/au/autorandr/package.nix              |  5 ++++-
 2 files changed, 18 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/au/autorandr/0002-optional-mode.patch

diff --git a/pkgs/by-name/au/autorandr/0002-optional-mode.patch b/pkgs/by-name/au/autorandr/0002-optional-mode.patch
new file mode 100644
index 000000000000..dc7db02a77a1
--- /dev/null
+++ b/pkgs/by-name/au/autorandr/0002-optional-mode.patch
@@ -0,0 +1,14 @@
+Skip the framebuffer size hint when an output has no mode.
+Upstream issue: https://github.com/phillipberndt/autorandr/issues/305
+
+--- a/autorandr.py
++++ b/autorandr.py
+@@ -867,6 +867,8 @@
+     for output in configuration.values():
+         if "off" in output.options or not output.edid:
+             continue
++        if "mode" not in output.options:
++            return None
+         # This won't work with all modes -- but it's a best effort.
+         match = re.search("[0-9]{3,}x[0-9]{3,}", output.options["mode"])
+         if not match:
diff --git a/pkgs/by-name/au/autorandr/package.nix b/pkgs/by-name/au/autorandr/package.nix
index 971e4d350802..0b2bab9622a6 100644
--- a/pkgs/by-name/au/autorandr/package.nix
+++ b/pkgs/by-name/au/autorandr/package.nix
@@ -34,7 +34,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       --replace '["xrandr"]' '["${xrandr}/bin/xrandr"]'
   '';
 
-  patches = [ ./0001-don-t-use-sys.executable.patch ];
+  patches = [
+    ./0001-don-t-use-sys.executable.patch
+    ./0002-optional-mode.patch
+  ];
 
   outputs = [
     "out"
