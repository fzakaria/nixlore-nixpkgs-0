From: "Zeal" <zzzealed@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mpvScripts.playlist-dir-conf: init at 0-unstable-2026-04-02
Date: Thu, 02 Apr 2026 22:08:34 +0000
Message-ID: <506144.patch.244ccc8f3f05@nixpkgs.nixlore.dev>
In-Reply-To: <506144@nixpkgs.nixlore.dev>
References: <506144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506144/commits/244ccc8f3f05744350f89e75cc101332b81b1769
X-GitHub-Login: zzzealed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mp/mpv/scripts/playlist-dir-conf.nix      | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/mp/mpv/scripts/playlist-dir-conf.nix

diff --git a/pkgs/by-name/mp/mpv/scripts/playlist-dir-conf.nix b/pkgs/by-name/mp/mpv/scripts/playlist-dir-conf.nix
new file mode 100644
index 000000000000..26f2a2cab647
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/playlist-dir-conf.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+buildLua {
+  pname = "playlist-dir-conf";
+  version = "0-unstable-2026-04-02";
+
+  src = fetchFromGitHub {
+    owner = "zzzealed";
+    repo = "mpv-playlist-dir-conf";
+    rev = "aac34c612a1ded93abf9234cf78be05acbce9b95";
+    hash = "sha256-lbaJ3WsEPxigrUFzS/ip6d6cfGT5bMDOFdYF+yIxIWE=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "MPV script that loads a config from a playlists directory";
+    longDescription = "MPV script that loads a mpv.conf from the directory of the playlist, extending `--use-filedir-conf` behavior to work with playlists";
+    homepage = "https://github.com/zzzealed/mpv-playlist-dir-conf";
+    maintainers = with lib.maintainers; [ zeal ];
+  };
+}
