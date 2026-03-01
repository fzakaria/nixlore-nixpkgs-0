From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/94] mpvScripts.mpv-cheatsheet-ng: init at 0.1.0
Date: Sun, 01 Mar 2026 11:33:06 +0000
Message-ID: <495495.patch.c10aa4e32bbf@nixpkgs.nixlore.dev>
In-Reply-To: <495495@nixpkgs.nixlore.dev>
References: <495495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495495/commits/c10aa4e32bbf4899eb96c78f942cbd4081e9a786
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mp/mpv/scripts/mpv-cheatsheet-ng.nix      | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/mp/mpv/scripts/mpv-cheatsheet-ng.nix

diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-cheatsheet-ng.nix b/pkgs/by-name/mp/mpv/scripts/mpv-cheatsheet-ng.nix
new file mode 100644
index 000000000000..be5af26af5db
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/mpv-cheatsheet-ng.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+  gitUpdater,
+}:
+buildLua (finalAttrs: {
+  pname = "mpv-cheatsheet-ng";
+  version = "0.1.0";
+  scriptPath = "cheatsheet.lua";
+
+  src = fetchFromGitHub {
+    owner = "ambroisie";
+    repo = "mpv-cheatsheet-ng";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5CVEf5SPNiYaKKp0tn4zhwUvP5R75HU5/B+l8KCXJNg=";
+  };
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    description = "mpv script for looking up keyboard shortcuts";
+    homepage = "https://github.com/ambroisie/mpv-cheatsheet-ng";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ambroisie ];
+  };
+})
