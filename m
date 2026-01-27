From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.thumbfast-vanilla-osc: init at 0-unstable-2025-02-04
Date: Tue, 27 Jan 2026 13:03:51 +0000
Message-ID: <484379.patch.8c5b78a04e7e@nixpkgs.nixlore.dev>
In-Reply-To: <484379@nixpkgs.nixlore.dev>
References: <484379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484379/commits/8c5b78a04e7e5b56b0d560907aab0f08ae852ac6
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mp/mpv/scripts/thumbfast-vanilla-osc.nix  | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/mp/mpv/scripts/thumbfast-vanilla-osc.nix

diff --git a/pkgs/by-name/mp/mpv/scripts/thumbfast-vanilla-osc.nix b/pkgs/by-name/mp/mpv/scripts/thumbfast-vanilla-osc.nix
new file mode 100644
index 000000000000..3754fc9920d6
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/thumbfast-vanilla-osc.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  buildLua,
+}:
+
+buildLua {
+  pname = "thumbfast-vanilla-osc";
+  version = "0-unstable-2025-02-04";
+
+  src = fetchFromGitHub {
+    owner = "po5";
+    repo = "thumbfast";
+    rev = "9d78edc167553ccea6290832982d0bc15838b4ac";
+    hash = "sha256-AG3w5B8lBcSXV4cbvX3nQ9hri/895xDbTsdaqF+RL64=";
+  };
+  passthru.updateScript = unstableGitUpdater { branch = "vanilla-osc"; };
+
+  scriptPath = "player/lua/osc.lua";
+
+  meta = {
+    description = "Modified version of the vanilla UI with thumbfast support";
+    homepage = "https://github.com/po5/thumbfast";
+    # License not stated explicitly, but is a derivative of https://github.com/mpv-player/mpv/blob/master/player/lua/osc.lua
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ coca ];
+  };
+}
