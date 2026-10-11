From: "en" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiAddons: add service-discord-richpresence
Date: Sun, 11 Oct 2026 19:33:35 +0000
Message-ID: <572929.patch.cde23eee8180@nixpkgs.nixlore.dev>
In-Reply-To: <572929@nixpkgs.nixlore.dev>
References: <572929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572929/commits/cde23eee8180e7755a3a434edb28bb317433e60f
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: en <54501296+2hexed@users.noreply.github.com>
---
 .../service-discord-richpresence/default.nix  | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/applications/video/kodi/addons/service-discord-richpresence/default.nix

diff --git a/pkgs/applications/video/kodi/addons/service-discord-richpresence/default.nix b/pkgs/applications/video/kodi/addons/service-discord-richpresence/default.nix
new file mode 100644
index 000000000000..86b43452472e
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/service-discord-richpresence/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  buildKodiAddon,
+  fetchzip,
+}:
+
+buildKodiAddon rec {
+  pname = "service-discord-richpresence";
+  version = "1.7.8";
+  namespace = "service.discord.richpresence";
+
+  src = fetchzip {
+    url = "https://github.com/Hiumee/service.discord.richpresence/releases/download/v${version}/service.discord.richpresence-${version}.zip";
+    sha256 = "sha256-rzJ3DG3055D0iE7dtswCTSP6sNCLsI7yqDIk2/evzgE=";
+  };
+
+  meta = with lib; {
+    description = "Displays what you are watching with Kodi on Discord using Rich Presence";
+    homepage = "https://github.com/Hiumee/service.discord.richpresence";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ _2hexed ];
+  };
+}
