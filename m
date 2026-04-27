From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/24] sqlite-interactive: migrate to by-name
Date: Mon, 27 Apr 2026 13:46:16 +0000
Message-ID: <514031.patch.5c47858a2642@nixpkgs.nixlore.dev>
In-Reply-To: <514031@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031/commits/5c47858a264205829d497a0eeffb13f76fd3ae49
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlite-interactive/package.nix | 11 +++++++++++
 pkgs/top-level/all-packages.nix                |  2 --
 2 files changed, 11 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/sq/sqlite-interactive/package.nix

diff --git a/pkgs/by-name/sq/sqlite-interactive/package.nix b/pkgs/by-name/sq/sqlite-interactive/package.nix
new file mode 100644
index 000000000000..549797c66472
--- /dev/null
+++ b/pkgs/by-name/sq/sqlite-interactive/package.nix
@@ -0,0 +1,11 @@
+{
+  sqlite,
+  ...
+}@args:
+
+sqlite.override (
+  {
+    interactive = true;
+  }
+  // removeAttrs args [ "sqlite" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4dbb34028b87..71a70066814b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7099,8 +7099,6 @@ with pkgs;
     sqlite-rsync
     ;
 
-  sqlite-interactive = (sqlite.override { interactive = true; }).bin;
-
   stlink-gui = callPackage ../by-name/st/stlink/package.nix { withGUI = true; };
 
   streamlink-twitch-gui-bin = callPackage ../applications/video/streamlink-twitch-gui/bin.nix { };
