From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.autosave: init at 0-unstable-2020-10-22
Date: Sat, 27 Sep 2025 21:49:13 +0000
Message-ID: <446778.patch.87bf69d9c064@nixpkgs.nixlore.dev>
In-Reply-To: <446778@nixpkgs.nixlore.dev>
References: <446778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446778/commits/87bf69d9c0640d24ad267a79b0ba43e8c019ec13
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/mpv/scripts/autosave.nix            | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/applications/video/mpv/scripts/autosave.nix

diff --git a/pkgs/applications/video/mpv/scripts/autosave.nix b/pkgs/applications/video/mpv/scripts/autosave.nix
new file mode 100644
index 000000000000..dcf0e72ec9b1
--- /dev/null
+++ b/pkgs/applications/video/mpv/scripts/autosave.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchgit,
+  unstableGitUpdater,
+  buildLua,
+}:
+buildLua {
+  pname = "autosave";
+  version = "0-unstable-2020-10-22";
+
+  src = fetchgit {
+    url = "https://gist.github.com/CyberShadow/2f71a97fb85ed42146f6d9f522bc34ef";
+    rev = "744c3ee61d2f0a8e9bb4e308dec6897215ae4704";
+    hash = "sha256-yxA8wgzdS7SyKLoNTWN87ShsBfPKUflbOu4Y0jS2G3I=";
+  };
+
+  scriptPath = "autosave.lua";
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Periodically saves \"watch later\" data during playback";
+    homepage = "https://gist.github.com/CyberShadow/2f71a97fb85ed42146f6d9f522bc34ef";
+    maintainers = with lib.maintainers; [ arthsmn ];
+    license = lib.licenses.bsd0;
+  };
+}
