From: "Lars W. Andersen" <lars@factus.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] whisper-dictate: fix platforms, add maintainer; add larswa to maintainer list
Date: Sun, 17 May 2026 11:45:21 +0000
Message-ID: <521229.patch.d3a678dcb23c@nixpkgs.nixlore.dev>
In-Reply-To: <521229@nixpkgs.nixlore.dev>
References: <521229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521229/commits/d3a678dcb23c8133dc9e6e040406ec7dce92706f
X-GitHub-Login: Larswa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Restrict platforms to linux (pynput is broken = isDarwin in nixpkgs)
- Add larswa as maintainer
- Add larswa entry to maintainer-list.nix
---
 maintainers/maintainer-list.nix             | 6 ++++++
 pkgs/by-name/wh/whisper-dictate/package.nix | 4 ++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 486a8a2c8d70..1c5c4df04d23 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15168,6 +15168,12 @@
     githubId = 182024;
     name = "Lars Rasmusson";
   };
+  larswa = {
+    email = "lars@factus.dk";
+    github = "Larswa";
+    githubId = 1431240;
+    name = "Lars W. Andersen";
+  };
   lasandell = {
     email = "lasandell@gmail.com";
     github = "lasandell";
diff --git a/pkgs/by-name/wh/whisper-dictate/package.nix b/pkgs/by-name/wh/whisper-dictate/package.nix
index ebb568d91757..7c79af7f3e37 100644
--- a/pkgs/by-name/wh/whisper-dictate/package.nix
+++ b/pkgs/by-name/wh/whisper-dictate/package.nix
@@ -65,8 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/FactusConsulting/whisper-dictate";
     changelog = "https://github.com/FactusConsulting/whisper-dictate/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
-    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ larswa ];
+    platforms = lib.platforms.linux;
     mainProgram = "whisper-dictate";
   };
 })
