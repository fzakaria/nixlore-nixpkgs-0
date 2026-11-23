From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bsnes-hd: fix update script
Date: Mon, 23 Nov 2026 10:19:33 +0000
Message-ID: <592055.patch.9080faf41f73@nixpkgs.nixlore.dev>
In-Reply-To: <592055@nixpkgs.nixlore.dev>
References: <592055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592055/commits/9080faf41f73e4f4bdbd63472cbf6f8eedc09ab6
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/bs/bsnes-hd/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bs/bsnes-hd/package.nix b/pkgs/by-name/bs/bsnes-hd/package.nix
index f6decae52c64..f95dabaf41e8 100644
--- a/pkgs/by-name/bs/bsnes-hd/package.nix
+++ b/pkgs/by-name/bs/bsnes-hd/package.nix
@@ -17,6 +17,7 @@
   udev,
   unstableGitUpdater,
   wrapGAppsHook3,
+  writeShellScript,
 }:
 
 stdenv.mkDerivation {
@@ -91,7 +92,11 @@ stdenv.mkDerivation {
   '';
 
   passthru = {
-    updateScript = unstableGitUpdater { };
+    updateScript = unstableGitUpdater {
+      tagConverter = writeShellScript "bsnes-hd-tag-converter.sh" ''
+        sed -e 's/^beta_//g' -e 's/_/./g'
+      '';
+    };
   };
 
   meta = {
